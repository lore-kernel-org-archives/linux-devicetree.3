Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554238;
	b=ep85ynbzQtvpu/ccfs2oyDz7JyMWYDOML3ilPkPX7exVvf/CDly9CUfz5RQ8V6uEEIoc
	 iFdaWjn5FnsmVfopRvhGY4jaJsIiuJFE6GKdvvfCU077hzI51nemFPQSiQCGFr1ZB3FOw
	 iX6dHsyEs6J9dfKB0BgweVpldW2FjC7MZwcXw9Hq9Y/YcfsflCEZbhneSe6VZ+Czh/CgT
	 Ol5s064ZJkRPUyvZjOtZiVQkILfg5OQswmMd/pss3xi13ob9xq7nsI8g6IyIBwRwQhknc
	 p84FojkVwhswP+jK8fSxRl85QG+KHAfL6KTdp582qvyJluvNsD0RUHSq6KQ+hNZyDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
	b=gjYml6lVhaJEt1abswpBoE8BlhXm9rqnnZjAZXzOXsJgH7TL2EuTJgRUu/C7WRkjWGsR
	 PJS854EZjj5Yx7HlTsbRrmAcutpUpGbPWC8Vn8UtiyGMBzbprLqdhpEyeOktVdNF1LCTx
	 HV/FQyCVpVv5Fqx2C0Pk4RDUD2Ivo1eWnXjWBO57IqR6fkgm7ezoLom0k6kTVqFMtwofX
	 EVblihMH7dlWjCKpkEUeYyMvdfmC1dZL/thD/+jcDAVR20+26WiHPzfSiaFk8XgAd2wur
	 rcvJIjRz+T6GoUGzuDePj2NpC15gS2chVHmbSVIkMbP69qjhXedtKCktJpnTufK3Etw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC3nnov1;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D32606A323
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D32606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC3nnov1
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso2358879eec.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554237; x=1798159037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
        b=DC3nnov1BoVtOzDstCL/KSMiqFDromtUj+ijXxy+nkMpJCFkFy7qDOVvCpw+cKdWV8
         A63hXWMn66kHetn1OP3bPkMkMddInvNz3Bh9OgrjmBbBnaC7JQwvx/htqmLytJBxzdHG
         f33Nz8XwCcEcPtcHcfD1FnneWC1KAKtuI5srEuB8WQ+BwRAkukzi13S/JY58hLOgmLJM
         ufmLoj1b3o93oTHuAjJ0KDuCVtuebnSQns9ap2M9Ydt4hdiePl8cTp/Ay/jHSi0SRfFm
         B1O4pJ0GbmteduqaomOwBe+zh2dhTUZPTKVACFSXoTOr249UqDnGow5OYk/UyoeGi83O
         OS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554237; x=1798159037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
        b=Elk5GanG136Vw/EY2rhEy2I6pkHdIzg39ANNE1KM8tKP0kbkyZ3llr3L6wtl7RkEZz
         m7v0JJ/N/jREhtrZ6w1HSKAPTwa2VQVTw7q/fYMJKANnTkLqgECavTqF9RQ9U2f3azIJ
         G4C0q609Sm24w2Js/Jj0oRA9/CGYt5wYRsL1PD1eTW6Yvz4hhopmNSRa6kOg+a+Y/ndy
         TNuJCGcx7evZJyunm223WjUHqGQSo5CR+t2vfJ2TcDO59X5e+fQ88fbaIzWi0W84nmao
         g0DiKRaS8N+JZBTCkkC8jg/fcalaMHJTU5CyShnVCIwBpIULEpaJCqhM41IIfMs+6uTp
         hAZw==
X-Forwarded-Encrypted: i=1; AL+hErG71aueEmiguWCdMcqlbdyrysmnaj+Or/vFeMsW9Inr6PY7O/yr+sUjfcKmKmHb6Vw00LQmSJqXUeGh@vger.kernel.org
X-Gm-Message-State: AB4q+uEVyXJ84x17wYi4yVz1ecY7OS1aojEbyCq4gqDJgbrV00DNWvYW
	gHGMesjccgCFVkRzkDD7KgKZ36NYgOpwK4Jd5L3hTIa1k9BAxbo3SwTf
X-Gm-Gg: AZFdTZcoCKT+GFUZG1YbHkKhZNm2QQHT4O+rd8JqveMXO7a9fSyzHJzwrvrwX7PrksG
	Xj5jlTUTAJcuxwo8Uy6t1IBt5yBP6KHAdiIKUhmqDjUYoOXQRHsnsgLPI31O6nc482IjGAc+qqO
	dCEK5crEBq3XDxOZxrnIjYkbkZBoUzVap//X44MIOryQSASztV/XiQNdMhobEKmWo3nq8bWJvqT
	oetR0YoqeJXL90kxVqV5f6E85SXRqsu/FeiBbZM/xS7CUkoXbOJRB75fbyNRhkxaQMPFivBTl+c
	AyFhJmC6lZs/+0Er+8IstZGSNhDYNgYpRMdMJtBBMXdRo3UFwSUnKSnQWWIz43sEuLK2Ip533Pk
	VS2CUfY15OXqir/Sv58poBhPfTNvJQzJI7hJEe4nLe1u87LxnvJ48C3HWIjCteEfmFyFjolgM0o
	Hh2ttOT2SxWVdwgBgz463Xz2bQIOdNkFcWqQC/p/aCxvDfO5XE6Y18hZVd+6FghdfVmAJgyPdOS
	H00m93qT295ZQWgULq7xYuVCKa/S3qdmFn9WwraCLKjBquJRWK6txuzIMvwFhuEcPm0WCufiDht
	MrT+fwMKODGMLfUD1pI1RFSzOnFbh3XuZ4zGljmtFWzDUjCZT21GF13hIZAEoB3sn94E9ncwwPj
	NdlGgO6pbiCeX/ou+oyDTe3ZqVoH2kabadM84f/40/+ALCA==
X-Received: by 2002:a05:7300:549:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a84d610a0mr440198eec.14.1797554236625;
        Thu, 17 Dec 2026 16:37:16 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:2452:deb8:b338:9ba9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm22736104eec.0.2026.12.17.16.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:37:15 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] arm64: dts: imx93: Remove unused DSI address cells
Date: Thu, 17 Dec 2026 21:37:08 -0300
Message-ID: <20261218003708.208822-1-festevam@gmail.com>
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

The i.MX93 DSI controller has no directly attached DSI peripheral,
so its address and size cells trigger avoid_unnecessary_addr_size
warnings when building i.MX93 DTBs with W=1:

Warning (avoid_unnecessary_addr_size): /soc@0/dsi@4ae10000: 
unnecessary #address-cells/#size-cells without "ranges", "dma-ranges"
or child "reg" or "ranges" property

Remove the cell properties from the controller. Keep the cells in
the ports node, where they describe the graph port numbers.

Fixes: 892f06a07df4 ("arm64: dts: freescale: imx93: Add MIPI DSI controller node")
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx93.dtsi | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx93.dtsi b/arch/arm64/boot/dts/freescale/imx93.dtsi
index 1123e372eb79..2ae41c5534de 100644
--- a/arch/arm64/boot/dts/freescale/imx93.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93.dtsi
@@ -70,8 +70,6 @@ dsi: dsi@4ae10000 {
 			clock-names = "pclk", "pix", "phy_cfg", "phy_ref";
 			fsl,media-blk-ctrl = <&media_blk_ctrl>;
 			power-domains = <&media_blk_ctrl 0>;
-			#address-cells = <1>;
-			#size-cells = <0>;
 			status = "disabled";
 
 			ports {
-- 
2.43.0

