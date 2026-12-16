Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413481;
	b=pJ0xHeoLxQOR96Kb3C4kmZZJC3SytPU9TEP2Z7z+g+eAlofQj+MG6EuDGJgGLFD8sc5b
	 nnyQegoXSvmzIDXOriZH/lDJhZF4NUo3M3PX5KFklV2Wq+X7GW/UnrKucBrlWeeYOZBv7
	 zdCxje3o/ayMa4M7qwhf0O/u7yF8Ofzpkl+sNri/yuXCTjbs3FR4TgTf75yQDrJxuiO/J
	 XqCqUnBuZB2T4Ljb4o2IdSt0iiF0NleZPe3pqLhqGs9HOEXAouE5Rz28ofHTkEvxBNqTh
	 B7LeDjF5/c2uc32Z9oRry1r69if3LvJges/p4gw7F0DBNi3uLZXqf29dg/eahtDweOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TrRtKfRRjUKSifWRpV1vjdl6Tp+yAlbHGY+th8DCMa8=;
	b=lfSG7CjOUn/HRrMoSPyLmHT/ezbvbGbsgdTFjnmVwAyxSePZqcUeXmIuNGZ77c5CmsCs
	 LT2qfxwJGX1vGM72WUnu3EuwiPETST9KzlUgz40dLUhQWTg1q0pSMWuU2wRZrJi0zz/rT
	 6m1XaiuWMrMI58sELekRIgvQbPkRgiaqh9TL7yO8TZFuTHSBHZW+x5/6riMdfT6Wu1s6n
	 eKpqFWKLlMbsBTgeWcOtCLogfcZBd0bJLuZNQprbo9eDGyQdoRXJnUy0BYTGIfXw+Vyjf
	 jYgh/lEAW9zykyGzCfwhbyrWahXAjUhJtW7TcQKK62+hUcndr+8nhWjTmBjVfQiaRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eX/ryRYb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C37C606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eX/ryRYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB431F01566;
	Wed, 16 Dec 2026 09:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413481;
	bh=TrRtKfRRjUKSifWRpV1vjdl6Tp+yAlbHGY+th8DCMa8=;
	h=From:To:Cc:Subject:Date;
	b=eX/ryRYb024zznRzBWxRvftKSg/uYM3mOsXPjweOWtm9B9C9ESdJpguMybndUspdn
	 +g+7hXP2G3MdMiY5XgcGFfuLbYOUX3tdSDsUxGRDM4eD+PEFUrhHB64oc1HY3XIT8L
	 gzTZ6RnPAzGDcQBQ8yElkLDkMvDkTTYBVxILgvIEyIQizF0fbIch22qxbSo1HJcKea
	 6UyayUpkQ3MIDrWbi8pUm/2dq/i/hbjhHiQJGaJs1MfROOdkd4VWAfo3E4oBauoVVU
	 zHwyPgUB4e2hpD32HEi5Dcjv4r/uq2oYfYQlvd6wPUHBhY5oUudCgBxCVh5WKWfEnj
	 bnC32UR+hWt2g==
From: Geert Uytterhoeven <geert@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Grant Likely <grant.likely@linaro.org>
Cc: devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH resend] of: Drop of_address_to_resource() and of_iomap() duplicates
Date: Wed, 16 Dec 2026 10:31:15 +0100
Message-ID: <09985e33e3203e575d9fd4cd2397f750711e01d9.1797413429.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

If CONFIG_OF_ADDRESS is enabled (which depends on CONFIG_OF), there are
two forward declarations for of_address_to_resource() and of_iomap():
one protected by "#ifdef CONFIG_OF_ADDRESS" and a second protected by
"#ifdef CONFIG_OF".

Drop the former, as CONFIG_OF_ADDRESS depends on CONFIG_OF.

Fixes: 4acf4b9cd4534aaa ("of: move of_address_to_resource and of_iomap declarations from sparc")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 include/linux/of_address.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/include/linux/of_address.h b/include/linux/of_address.h
index 0cff9036539168b0..eeb7dcf2de3e28f5 100644
--- a/include/linux/of_address.h
+++ b/include/linux/of_address.h
@@ -60,9 +60,6 @@ extern const __be32 *of_translate_dma_region(struct device_node *dev, const __be
 
 #ifdef CONFIG_OF_ADDRESS
 extern u64 of_translate_address(struct device_node *np, const __be32 *addr);
-extern int of_address_to_resource(struct device_node *dev, int index,
-				  struct resource *r);
-extern void __iomem *of_iomap(struct device_node *device, int index);
 void __iomem *of_io_request_and_map(struct device_node *device,
 				    int index, const char *name);
 
-- 
2.43.0

