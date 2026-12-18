Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624498;
	b=eLSOj7k/LdnzmQwHZDIodZA7rtZP8qgXTfCY+bmMKwmGJOxw34Cfw7wBwEjCiYk7B6zb
	 VhjSTzFByLRtffexOy0f/Sq1vFIVjXZNE+UfARZAXBlWmbhojSaRjvCO92UQVgdDjKyuI
	 phJ0kAqFTAhWTd7hPyZxNxqMcrP0gvCbTiLMNklQYaeBxqI9qR6eYKXif+zoDlVslx7FL
	 hXvXFV/fWIJimOf5Sb4ljdjx8++KM/iqshdLEFbfyY/pxuC5CgByJfTvIE7d6aNMIpHUU
	 OEV5pUaCzMBmVLOsoCAWAOdHwcFNgcJ/Qzt+klV0n8Qykov+ib46pvxNCWNBlWXLt7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
	b=OFGt7XZhnVRP06RR2JarvRJ9Ne9/3lfdO6nRz8q/k220yH5nFk4Jk9Fp6tEz2BseVpUy
	 Y9sgbkNCysuV54cN69Gxf26WAO4JfC5zWdg+TLx+MFd91Q/YplQwjBJJMVnesrVpT9/Kw
	 nhE9BWASOLPF3sxNYmPXQeqJIlzFpokd3JofCSAn7fFTIP4TiZnJZDKuiW+oagHs3xtpX
	 T55f1Zvfsr0+eKxbCI6PFe4t9+9YqiOEQY0qIIIXG6GNZF+5Tt8gyHo54BwojMRNjqWgg
	 1ZteOXUvFBLVJL4t7oM6QCUv1hza1MTqyoBzfMMMjqJYjA1HkpM3R4zVKrtGavkXw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wb/xkYrW";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654A0606A686
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654A0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb/xkYrW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ee4098b973so290593f8f.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624496; x=1798229296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=Wb/xkYrWqFvzPXkcZuemGUTil7fgChdfK17DEKMNwFlskhhB+w0NXyHrSMGEcxPssj
         DOZJNCcx26nK7YTzTo608VNJEhfcjSjJE5YqmkrR+aZeXTx1tuawOKiwCXTVaIqG9anG
         A4c4tqIbuz+sjJO7zNXDDPlfv2fgy08p1FdYfujTceN5gJlFkxYUf35Sdr48vkQRA3YM
         NUQTvtfvLpBggG1v/i1MSfw+dNwQVXvSRZO1LbRmy9nBdIx9M4TeDQiCIyXXkJGifUDu
         sdN6F9Tm3PD+6vE0Tn90OcyWPLL+djhT/ZuGESZjmWTyixhJRZMQ0TBuIuToDxlkaKnk
         ymrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624496; x=1798229296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=PMgB7hyoB2NowbThhXreUtDBetjv2TdLgi2kPgITAV9S++C4bRZMKKKjqPSiTfRSAS
         AsUvHmWMlVen4sm4NpweSMVjmz4wep09OdlxGQQLhRjIzgqqK+a7ffCWYdZp/OrT0NNX
         7kip6jZtt1U4+PkD8EB3hmTCKuzFEeNVg5waG3aeLclQIntu/wBEsfPydKNC3/Nn147d
         LpRlIcdKBzgCeeIVWfrY/zQuUvwK4fNH5GXx4l9/RnEN8HeAQeNFMOS1i52CUEHTznf6
         1s+/WZ28lCD24BdMWs0fAjiDB+hvfBfcWEzjr+ydbv/uJIwS3kSgJwv5ZLeLZHlVIlpG
         gOqw==
X-Forwarded-Encrypted: i=1; AL+hErEUad6uTwdUYRrSX+lobbd+RzbLJvTl4XAfoB5mL+HM0BcAfFP95K8WPsKc3paQeFROFj4xiHbnUPkC@vger.kernel.org
X-Gm-Message-State: AB4q+uHZu0G/SAvM7ezBK2TLarssBkmEya2svUNujXkzbRGmzr7CHQH0
	Ohuq/gskoW+7iPR2radtenfL+XPEyEdsNJIqWkEWT7usa9Ua/2KFLhoM3F9H4w==
X-Gm-Gg: AZFdTZdg9oQx9ayMhsj2+kKjLXQOo2G6jvnpkMSJStL9zXLSnynOjgfBGbKIXqEhlw7
	GzEncXIUmBnYXR469LNqVM9kFjDdI0Toqyi9IL3oQjGacNP4kY8qaF/WE5IW8mk158MjdSyBQPQ
	Zq0eCIV2Z6RNGac5uoXLcw+TuLyHUlYvSWEVYg2q779Tos+KT9XQNhkGKcbU9oUUcMJFxpbzvan
	8qjx/8cIe3IS0dufTwyi8MJo9AJJquilHRFPx7MjdHr1oFIN/EQGCi3x1h6m7vnOSZv0O3cWglR
	6RkBuU9l7oW/ZfzyuFjGblj2ECyUfgWDSep01WedWMslrytqdqjgxv71mLlptEm906n0l4K1jkq
	LAHeXEtY/j9Q7FWs08phlvPbHch6i4SmvLvcvQmreWaWabOi72/IQunknOpE9JqemQ9+MdH9LeF
	P7QwyvVnzsyGAqg0xIa+hS+RMBaZIytnFMS3fZG9oXTM7LpWqCO8/s3k3H5T0/YmunxRAN8HzNy
	vMyCK3g9PBdqYImsUkdzpud2fjPdmv0CrMPb7rUGf5ppJ73/YmJu+5iUxRZ2KyLua/LF78Voca4
	NkJkTJgh6PXIWhoWAaDzmS2ElX1Y7+nuxeLwbeazVE4XMkXj9HMI8xqIfyajVxQXzsK78eeTeL6
	d8jQPNrOmPzDs8Tzh/kZDZhrhhojWqfrl/Q==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr10087272f8f.23.1797624495809;
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:12 +0000
Subject: [PATCH v2 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-t2n_bringup-v2-3-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1170;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=1vbOyH66u8I4BCw6AIyL1wLvrLldJAIeVo4IvZgGCkY=;
 b=1o6vRXuJTZG0UbyPuexDLJVKG19/+RjODeyG2lChISIs8346jXKKCE+h/3X53bIgZqxvvsGJs
 183OSvvapOqBXVjs0biVX2gW2Q7p4V9dRjJYYzN+z1C5idTNImdJTQi
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

