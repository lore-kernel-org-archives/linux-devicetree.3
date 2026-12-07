Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605973;
	b=Qb1Jb8PUpO0CZdIC6WtrmmSoLl86/bqauhV+AdP/DovJnXRcKp4T6Cn5EKfPmiuoEKGH
	 QDlC1R+xjNxhTBYy6lCh5jNJ/59GDDtSqwg8F2bsytNUf7333ZZtIVL9MlMjOjwGaRwH/
	 RzrYYnKv6m0St6B+28b3TDoxgJ/U79elBhZgEg89XWuKVrL+QK38ozoofMF8BC8qzJuNL
	 wrmAsMDyEMefs2nEL8nQXCEulCcIsatzRcLOoA5cVOq/YEXgnCcTe8JfhJDx+/aaw7NJT
	 B43pb+JSlh5y0vfg/UdFKEmvrWreKVkVyleOBXOBPJN4QVrsmaeilmce50xh0Z8pR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
	b=BGAt0WpcOceLHboqrDCTTin3gXC/9lwee5Klv9Ar/rnOrkx7mX5i6I1Y4P+ir+erqGqs
	 Q36ScN20fG2C6gjUW4Ud0NQfFdxigIFj0QSJYhzaKcDcrE/C9Jnst2IAPf5PhXjNOx92n
	 ag9XCDFDOaLfoP1tbWLM+g3dwX4UZiWL5DlXLzED3Ig62ayRuwwjgtnEmjhrGpQ2WG6aU
	 w6R1cJ1ysAn+6/jwtRSk/dz4nWfm3Or6DUAHQW61bvxD8QI2ejSImdQoZh6SFWCe1lP0r
	 PCdVv3jG+wqsgw5pa/vzxniHheX7M7P1dsJn/x84GBSLXUMMcVLG0qADrcNJdp0CCxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+jyCawh;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08009606A334
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 01:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08009606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+jyCawh
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso931172a91.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 17:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605972; x=1797210772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=K+jyCawhei0eabNGXsssSRY2xXOpg7LrF/f3PSAp/AlMiNh4z5qNTPmpfTPiUSCxZA
         PAHODKKg1IzlreJhfHUVA44lqmFs3hpXR8wZ/t3VhT58YGyIXssYk079t2Lu9AyUeVCP
         +okJp3w289IQhI9OCVMidPy3N4aG6J24XgQM7XhUTsm/B/Re7xMo+ifiqZczFmiqANny
         ztgtO7dFwv1ma9GRipvdHU6AbYxbxQhUVmZFJUefvt879Wecm/WahtQXLDYIDNV22gnM
         iHsH7hsvFDvr+u+QAD2NUjZwZyWsjUPYKIOXoAQEACEXSE3mdmsd6H/ZnO+y5oeNSAkY
         Cp6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605972; x=1797210772;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=eLFAxARexdbuunSNg76VJVdelJZMLsWbxTQcro0c0ol1+QgdW4l4WgNjw+LIAxIpee
         pYIOEUxu9mx1vJVPkKtF7b9AJrlj4bMgzGExBIVWfco0AZgqA2y42GLJ5wZzroEsvN58
         dlGwoTPmSVCklGhieBv5ifIfiVHK1ha5pw3J8u8x48jswJ+N4YERw8WUCsklhJOO/aaP
         mOJ3PQnwcsCvyUcd51/9+jZ2g4yvPqfQB0PKDxCVjv3hchfqtrkxjsWDiiL9sDznwd0I
         wKhuT3bm5TVzyIz2faaWZJB9OGc54J5o7+vfG2mLTR9K2F06o36R0NdtHpXsWSRIkw3t
         X8OA==
X-Forwarded-Encrypted: i=1; AL+hErGHrA6iXGMUIWPN2FDtKVQ+Fk7Lz2/ifchs+7J6AiUL1aAIEyzGdODXrUrryTqGr1z+X4iDB7pvSB4r@vger.kernel.org
X-Gm-Message-State: AB4q+uHyBorodPmantyBEMY+hyd+AEhz1Z1BZ/9PS4eRcrn6t5LXW/lc
	+v8P6TOtMWdNF2+egLW1NyFGchSGYfw2Vg+iRllTQXCwfnKDMFgLas/H
X-Gm-Gg: AZFdTZdNdImMnhknPbzMr84lggmJPHrepRlYcA+Ws60K3VBkZ6INxlt6QkqppJlsILx
	QOZIZovVPjr16KrIJh2xPrdYB9vDqB5m/QE5QSjytFS3kftLHlJ9E2KcIaFW1QU1okAePKv+pYj
	faoc/0DAc7/yHg2DzeSukxpNW/uzo/e0Zw3AJy+C4wg8qs/IHQMpmeGpPMLe1Ag4H1e+ylEkru8
	AQ6ByOybGCqHpWXcaoqoClu01ZhXmUyd8EeSy95L4AYj+zkBZ33ScDL53MokK/c4Y9Uchr6MO6V
	5MfayBHkc6ccZSadh2KjUakmXI2f0cmAOGHzXuTT2FRRly4q+xRCvR0eMUS+Y4ECkdB9+QK798D
	hn47Tc2jJoqEZKmCtlSMbNRbbNPuzE19aR+p321+L6tnw3tfKHeSYiHPxnjpR0eTAkS+Hax1SWO
	VCkQBXdImPLbZ9jfdpS47TLdaTp9QcE0hLT3Uu5VM2WnOaDLxZ/vlDffT8UU6pZ7y1IHHppOseI
	ajq9D15uTJA8JT/zX/48ZFizgpNseETVQnWPF/nG/c47hfe0eAD2Ph3SoVgm1fLk0thaBPauOuB
	ASe71/KZt/XzM44D1n6J5DIJe56e+oEio74BhKHSoYOeJIPM
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8318506a91.18.1796605972337;
        Sun, 06 Dec 2026 17:12:52 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm19715002a91.6.2026.12.06.17.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:51 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <chen.wang@linux.dev>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Han Gao <rabenda.cn@gmail.com>,
	Chen Wang <unicorn_wang@outlook.com>,
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
Date: Mon,  7 Dec 2026 09:12:38 +0800
Message-ID: <179660593394.190466.17872207779697424679.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
References: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 01 Dec 2026 05:21:35 +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> [...]

Applied to for-next, thanks!

[1/1] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
      https://github.com/sophgo/linux/commit/3280c59d9c37d27f7fe0b327f1d54c9b932dc0c3

Thanks,
Inochi

