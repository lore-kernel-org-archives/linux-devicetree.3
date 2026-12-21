Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854241;
	b=PscIV8eRXXvmUVQto965MaU4Dasy7XR1p2EqTcrmLMv7yMC3DAf22x0QL5wj7PxmV1Rq
	 a3pxmlew9JKdDUDIKtKyt/HYYLPSdgyDamyKWB7Hki2E26Kd8Ng7yBLUmSTwJ8qfdksU6
	 GMtYSQjQ4AOe/0r/rmEg6H0sHLWB7FfOKkr4gA8Qr/aYEv1NQ5y1SyvO8AyryPx0YM7Sb
	 /G8SRlZZZ9P4y9yFj89dE/efFjd1VHO8tcpAtb3dijjOCUr5YMjuaMbVmesTlcVt0ax4j
	 UTh/7uqlBCCGp0X4sg0MohAKU2VQ5j3j9ZZgULvVQXBQMeDA16eGsAGB4Kfe0qKy7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
	b=PMRQwRoW7rgq35IFYA6n2sXF8KZSvrT9tflLSISvFia0r4Ndt4vFYGIt+hIXmtprRPy7
	 lApGHWoG/DtDgQLhUZ9xWFXt39cbUvklD1xTa3d55Dcr42bqFBXGZux3WtKxWVkn9cvAw
	 h0Xjxc2L0Yp8qB6A59mxvtFXDwX5/Zrg4+aSjDSRr3y8RNkbGl4jEHz62xlOXzxNovFCr
	 9eAGv7wXkNrVubbU94YVJGbhKJhPFHiroXIDlmmUOT31EmnGN6UXU7WOjpouagkSOQOcP
	 dVvDjX/7P9LbkvoZUns7lTJgUYtYuNqCcPWzpluXorLuNRj7cH056GsbARz8yh296fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDA161QW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3094E60A260A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3094E60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDA161QW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so38843235e9.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854239; x=1798459039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=PDA161QWUKo6g4qSQtXjC0ZlFssKYTSEyKr7SYOUeJ1V1+LNKZpr1qLszO2mmjdkdI
         Z1AdSIgZ3o4Bs/CPSGSFRhpxZe13YFT68OqjuF6txP7LH5SyA76ymN9stH/XUEIsolnr
         2SQDwB4SWGSsJxV3y+KQMFIsmltyxzsmxl2qHnRCPR3LUSktdUxytnYreg+fZOo7tt99
         wsLyL/hmg2+LHNFkl2lJ/jGkvsVTgxks87sOfnTIiySa+eaekUNNmPSvkZuVa+mOjZnL
         Zn5gdDFwEBKxSqUsMcTQBZNOdJwBiznjmg729pbpnVK01hHmT7qjpCayE2NIA/mDpuEc
         cq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854239; x=1798459039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=SYGnHuHFiV5iUC5OwVWfRaqVvUIrapnSQwtqY18YShee5Rw3XwaR8vFx43pFFprfR3
         H+9TO9Z8f9pRecHKhASB0JP1Gg61hGtrPnXri1EiZR0GZYuNdseU1ni1Yu07De2J8KyO
         XdyoDN/Wq0qxgo6TBelow6Rke/dCAcw6R8bpEsBaAM69YIFMFV9qMithnOrG98njtvxz
         elvro/9gf3Nfcwg5sxhV0o76LEpOI9sbCuuwH4Aqqv4Fpps99lyVZXQa+ZC+RLpP3eeD
         GmPJp6WquM7R22yxkoY/B+1BwzrkGyQatZZStldPnemgbTNDP8A8mft5mIW98bZCRQXK
         P+ew==
X-Forwarded-Encrypted: i=1; AL+hErEsfX+iSMJm2pX+Kvur9d/TOGBpQBhgVgVJec1W/ivp6Hk56FJcsSQeLupLvHE/uxx5ZyvRuGnNts2S@vger.kernel.org
X-Gm-Message-State: AB4q+uEwFM1xAMvRfITbGhcRZHJhObZdex5jNMANGvocDO556/VgJIt0
	Er5juveEpNAGjxobtdiiCiH/LKN4urWTMW2gHbQzDJr9or+cRC3cHx2K
X-Gm-Gg: AZFdTZfTRYknLkHnLyaQSvie0EQTQUrdTRwRroeTEgkHp8iBW3JsPr4qTaBETWjoQpX
	cKTXD+h12ii/9TYf/htohqNtuvM93YRgxkaWqXzmu6cP+BjJUhXW7EE0BIMis7XkKs07pEuHkHT
	GB6CFoqqGrHXjhlB5qsGfpUzhYzg/8InPqotgdxOhEqYOz/rd/6DkZSEwSYqGpDCDxH+KaEduzi
	gQWfH4PP9qAMqiRT4bQwMHpmkG1qj4yi/fAtSf1AGjRL/hPkvO9dcDu6UPEeNu65A2enHgOtc3x
	j9Zm9FrV/pyG/K7wL0t10tkqVjKfHe04qRkvvr1PTgXthXTC1IVxzpEj347CGbB+WjUSs917/Qo
	uHutfoN3W59cOhaYFN93nnUSETY2yS7S7MyfEp4bPr67TSLOhU4X0hnM3nfb9Tf8JeMT0Do5p8z
	STe6LqxoAJkpE1EShqfUo/kc82EjWPXgkmfe9eXVElhUi3UGVzO7cAoV3xTpfoOVw7X0Ry1+AAh
	vQ9U77SNPPiZnuNfkXJlLJ9g3tVKRY4AW9vbuMmcaFRVVgQdAtp6FhYfAVwyTnNeox5WNt41WLw
	tTHH5QB5VRSBWdhoKEvG/1mlyod/fHZVXK4yOcd+mUhMY20lPgXreshcObt3e4yY6qsXMyF4QoY
	79LexDVJ85TbU8FOEeMi8ofZQHpDQO3mobpKbLME39Q==
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr120999765e9.1.1797854239457;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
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
Subject: [PATCH v11 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 12:57:13 +0100
Message-Id: <20261221115714.99826-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

