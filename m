Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844555;
	b=mQUkIJ2VaqgCpQLLGPZ86FxaNwMJmh/TnLDVfOGYFaZByaKOtpMwa19ZEhMpSMOvrvzc
	 niEhK3Wu2XnjzUdv7/SGxDd6+BkXdNhLUN769rQtmy+NPjxLgoMUSLy9LgII4mnRtcful
	 EjlxGrqIimJH/mMghQMdS3SmmcQvFnqT7k24vXPWm5L8xL65LcO2z2ZfAsrxmPcGLq6t+
	 kfjobIzJ6+DIqoOfbND25TCSUityUyBKW7sshouoV0oulGTLVKeJTi3CZBJPxGfAzqFdW
	 zvtuAk/ojH/ZkY+KcrTmUJK52shkMRZejA3ONKbe8fpQpRJ/vmGCQfjQ7xw4zyyuI7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
	b=It5JmXX7kWvkgnyOZunhSzOBxorKrozbISxb0+Un8mZKHjeDG4QTwoZw9wr5t2DxvEO3
	 ezdIoeeuelzbWX8AO3DVxSaBG+dlq8o0BU1WAPM7C2FoSuGJBOPun/emWDT3fYcNF449I
	 LTZqAvgIioO6NR9sOHkbaLPB2wD9ydWGlVuyDO38hg8+GkvbvYB6b5TkucbwjnvrdUpG6
	 f9DE3K/347hYqEDxErM1xrDAj/HIlyRk1FPtVQCzlaCD3lZIlFG/lE1FocgLhOT8JKPDK
	 TzRx9Os4IZVmp7VrZXeUdpM1Xv4Hpv+5+qRp2QYhaKeQ8/1TDEeRH6gY8jboEFDhAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0gs7A/Ly";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0248D606A6B7
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0248D606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gs7A/Ly
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1832428f8f.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=0gs7A/Ly93j2uPfHR/xIw4xQLSpoGNWNyFSjofKiyTs+3UXa7zbsz0e2MoyTKUhG+O
         ngywijyX6XnPcimSbxJwgEauKjp+TdL4STiVbIjGCN9RtwC50Zqkgfe7zMeUcJf5r67u
         Ptcz1+GBJHsAEUNAWupLGd+qQZjhdoboYITwQhoci+qpQa40xtfU6qYBBCJ2trfNTv1B
         xsSuX9nYOxIKZ/LT4Trdbf+VV112cb3wUq0m497M6tSSJxBAJ9wqT1LKcyNCN7Gqzd8U
         OfBAn56iEqyWimcE/O+Ow9RE7rW2MHUAYNKcZxTg7DSi71gPSHk+sLRzoTtTAZa2Mxxp
         RWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=ExEfuO2m+yLszC7Q1BQrbfO1RkpgjeuSZIoadRsCUx7aISCbpgVFqYFyW/HM/2NLvQ
         MXHMNZXjlvRVwOc64CbgGaNv3ARXE0oUqFAT0u2OCybAOi0d+UXF5Yn+GmmWc4JipQIo
         4jsWYv7AB7ddHgki0nWXGVOjRGkWcg9JF7zSglxVOqJzk5owBOacf3wH/XZuohvVGQst
         6eU7Bc5GwX7ierWFZPbkZkS8ZDhbExXnnsFrHjotPOC4TtPK2y9hNmNd28UGa2CzPAnK
         9HhMkc2YLAzqiTGWdkfnnqjW8g4bgJLfbl35rJyJ/rKkmIqpwE2YfVCPI87KSP8s3ZVJ
         cz9w==
X-Forwarded-Encrypted: i=1; AL+hErGiKcpG8M+c5aXYhcWfLIaZxnfUZ0Tjn+E58yX0wqypZbYmrHsaegKAg/MMeia/vq/iR0x2DRPIIDJQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFG1bmzMt0cE6ie6KepdziuzFoeeC3LOa9b6D4yRGbWGj9fxi0F
	sK26twSoZSluvppxCqe45UMrApJunyOifZq/I4MMEzmngbebdAqqLKLF
X-Gm-Gg: AZFdTZfzzzWSTxqwFkmJK+vHYxvhq/1eKrAbqNW63IwHqADjsiQoGSi6ZRw0AbCSm9g
	vDOXG/4vWSnRpDuWbdP0hjQPqDwy1P8Y5q+ixClHwDvkfkQgTF0Q5T3mCdAUYSRP4M4w6EcNv6G
	3BB9Ad+PjktcYubXkDWHgGLoZceR84usbZxiyYQfCwohlmpqMGhKIN+IJG1XsqUpYyuN/+pLI0M
	Vszz3OX7fNdgcCJuuPyl2pa5A4oU6WEr9FMT32bmdMtdpZLG/Eb9QQZcV7DBT8e1o95HBAsU5H/
	diakNlKNsoFV19AKYpxISXWkIg7NlH2UX4Sv3x3Fi++/4NImXDlDISSJPDVuKy+Zp84utoW6er/
	tgEaKhEGtlmGNYAa9VcVgQ9Yt80G0eJ/ayixPs3dPFFsgssL03adFxVup7ev+qmIpp5s3sPjG+D
	RJIzAaTva4se4/h/IpCKqJvIwAhR4ywDx9X5B0rmFSayODjjfuJJkSzvAFd/l2UpMhOzs+6/W7X
	0Dq2BDK8z6B9CnItXUZEns2RDtOG7o1uTs+IYYcxXBqxmxAbpltbRgBvhFkDXnzlSrxler8TZHO
	Mo03U5+1T34kmmyRWff0+qNTabRcVyOkUw8ByRK77zHyP+rCZaKjuEHwwBLwyX4Q7yOsXyk2zzs
	Y7z8Ctqjl7KHUxTjpYWw0NVq8s2Nr59SXMS9tf4hWKg==
X-Received: by 2002:a05:6000:1ccf:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4ee522165d2mr11533443f8f.9.1797844553513;
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 10:15:48 +0100
Message-Id: <20261221091549.17221-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5

