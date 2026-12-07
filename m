Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677472;
	b=pUonOj0ezT0sFYO0WCKu2bXeEtc59MqYtuufojGaRBNXPQAHxJxkMFzvV8uQR6CFBb4v
	 0s9C7NqNerpZDcm+roATBalesammaf9um6A/iiTtsQfNXESpLO3IrzdaIvJEtUKT22CAe
	 wrOMz+pHXNJJkJeWsGNiimPZDZQbVb5wzfs73LZvuU9me4sbPVCbTTwT7uX5lSTfbgQn1
	 vSa6GO+QeuoPcB9FmWR2o7H2uI3lJZWPIlgRuYS503ZUItWJPHgevXAusT3MKXE47ekiw
	 ZXGhXeu7s4leutprEbDa6CvV+iN3fFnqJd/Ggx4+b9a4eDPMF6Nn2HV4vRPKUWw55xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PiV1LiTkl9AViCGuqyF+ed5s7uP/xO+stgtAW4+cCMY=;
	b=u27ICEBR/1tPwiFAVZDZHkih6fZuE79VzaoBBlXoODuvYdHIEZ/5Q24iNTVGIVwfy30/
	 m1wlfF7swl/T17ZSxkve5Vm4Mlpkg70uM5YvIRehY5apy+R6SxUnQPAQ32KqjFaem0ZLe
	 7WHQNrvyWvsnCz3P03Bm72xcsjK8A4+vJ18qwxHTikyY1cEyvwiNowG7bzIEXaixS/m8j
	 DOrMB7SLYmG/XRJrvTeTqh+aWoKNVIaOEw7D1jiMee6zSLrVSqLctB9rnLhOMhsK7ciMd
	 Spb21N4nUMC937TzeD8ZnQooc6w16Exw3wDTxlCB33Cn6QWksABTAwFtrn+4uOY3aCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GFt0Ib/l";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C0A606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFt0Ib/l
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dff56e9033so55516b3a.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677471; x=1797282271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiV1LiTkl9AViCGuqyF+ed5s7uP/xO+stgtAW4+cCMY=;
        b=GFt0Ib/lnOBzJt5SIZWsZcPBBfQtYX1p0UKL2hg1BVz5uQQGja+uJQKwxuZXmsZFfA
         E/pFPn9EDRvx3v3vdfCP6VdVFX7OPNysZLp33pX262Pgvl31V2BPntfqIQBQDPb/xmBl
         aB8Y4okDcRhpaegOnbYwZvt7b1bBul1t9rs8nr2RgHnLnem6gwjKBWUcZZX4jiLYl0Jb
         wdoiCmWx/9kvpBt4jE3tlroRtSpqA8fF3hqA+iFECBtAzWHR+yl4d8QnGlrG1B8Htfg7
         zLo4OoJIcZsXjb/9wgRfcd4Hxs+/11Uvg7E1kGv8qOKOEJgH/XZfd3Rb461vrQO2vbOi
         ni0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677471; x=1797282271;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PiV1LiTkl9AViCGuqyF+ed5s7uP/xO+stgtAW4+cCMY=;
        b=Q8WQWBFPaUOYG1BmcQKITL5Yr23nI9f0whueKqHCB5dmLaMcS8tWsyc8PKjiHj/gx4
         cWaKpWIFzOPW9SB4YCnNJFqtrIMoYIVxlkECDCqE4ntpGaMPOuxMDotrCcjdIsTcNSj8
         byEn0SQTQt28154CN3X0sDG9DKINojY8X01s5iTmPWkZ2LVQaAN0gcsbT6JfCxJ/dzlR
         sP59TjWXPaQRnKLRi9xM1hySwGjVXxCWIT6HVTCL/6pteEXfY+k0wlaioKoe/zznkNv/
         m4ikiYClbVJbreBWD+doPDH2K62TZ8H/V2isPgTPwtMvfx+IYsXq6DtrnJdWQGGM60XS
         DKpQ==
X-Forwarded-Encrypted: i=1; AL+hErGYKri8h2cD42JLIm+v7/DiLHV6dwGTxctCE4NjhS6spQrA0TCMcgKSwtZ+vLor5a/fbDdGR+ODMIlw@vger.kernel.org
X-Gm-Message-State: AB4q+uHNHvmzm4acCNx8jhrc4CmUH0KOCpGH6lwlB2RYFCuoPCEPj084
	w6hgISr0DW65aGPxjxpJA0zjWaSH4SBCOCMJyPycNqdCKmfmMdVJf2mE
X-Gm-Gg: AZFdTZc98QNDHAFipk1nVvJR9tlE/y+PpuapW/FjNTVgy86I1PQuE/+Vd3U5G8vzDpE
	qLCGxHH3CSsik3we1ppcL/7uhwFbVPRJ0/9cFDmMcu5GZK6tYnsUGVP1NUBRfFE3lDcNHGLZI8z
	mjITEuSHsunYeq4HjedgrBSEoxflHK+zIR+c4vzDh+G4FCiN3YfkIj9yRbla0h3yzB6OqUTsftA
	MWOc7ETL3h/3U5RokV9Xs4kcPdKF9zuRopTDu5oH15AZEB15MKR8codHmS1smX68Sbv926v4I6b
	yh68rPi8gdnlMcStIsD/t5ZHa2lJbagWjq58NxZ8XQfCWMNHEVolKJhN66y+Nc9KtQrDGPO9rck
	794gOhWXAp3J8aIqh/ijmqtse57/0lqPWb0MnH4G6XDACCwdVWstiw9WJxyx20j4N4fI2MmjVwV
	zrj25LK0O1Pq6anxUmsAtodGTCC3USFguV985OGD3bNWo70iHgqA0aP43h09BKKSrVFlnS2HEBu
	iXsdEiFAFrAdgsYqQU6UVgBX3koE3UxN6HNJ+hajHdcIrQTPKEXj4PwSYHYRfYEFH6RQHk10JiK
	t5etNLoR346EfIlDE3A+N9mpLH4rY23wS7LdMFGpdP35YLQPGrFc/o0g2iS104ygrLIWjhypidX
	zMdDJAJUh5l/j0wq0GczRIQ9IZfxf1IDlfKvXpI4MgMT+ol0TtXQ3UwIguBmkLyv1lY9XviFs8W
	upmA==
X-Received: by 2002:a17:90b:1c86:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b5e06a2337mr7786506a91.29.1796677470947;
        Mon, 07 Dec 2026 13:04:30 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm111111a91.1.2026.12.07.13.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:04:30 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 0/3] ARM: dts: BCM5301X: CPU port cleanups and gmac0/gmac2 enablement
Date: Mon,  7 Dec 2026 13:04:09 -0800
Message-ID: <20261207210426.70691-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are fixups on top of the BCM5301X switch/GMAC series in
devicetree/next, following Rafał's review of v3:

  https://lore.kernel.org/linux-devicetree/35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com/

Patch 1 drops the meaningless label = "cpu" from DSA CPU ports, both
the ones added by the series and older ones.

Patch 2 enables gmac2 and port 8 on the Archer C9 v1 alongside the
existing port 5/gmac0 link, with an nvram node for the gmac2 and WAN
MAC addresses.

Patch 3 keeps port 5/gmac0 enabled on the boards that were converted to
port 8/gmac2, since port 5 will be needed for traffic the flow
accelerator cannot offload. gmac0 and gmac2 are enabled in bcm-ns.dtsi,
and the NVRAM base MAC address is moved back to gmac0, where it belongs.

Based on stblinux devicetree/next.

Rosen Penev (3):
  ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
  ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
  ARM: dts: BCM5301X: enable gmac0 alongside gmac2

 arch/arm/boot/dts/broadcom/bcm-ns.dtsi        |  4 ---
 .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 13 ++++-----
 .../dts/broadcom/bcm4708-asus-rt-ac68u.dts    | 13 ++++-----
 .../broadcom/bcm4708-buffalo-wxr-1750dhp.dts  |  8 ------
 .../bcm4708-buffalo-wzr-1166dhp-common.dtsi   |  7 -----
 .../broadcom/bcm4708-buffalo-wzr-1750dhp.dts  |  7 -----
 .../broadcom/bcm4708-linksys-ea6300-v1.dts    | 13 ++++-----
 .../broadcom/bcm4708-linksys-ea6500-v2.dts    | 13 ++++-----
 .../dts/broadcom/bcm4708-luxul-xap-1510.dts   | 10 -------
 .../dts/broadcom/bcm4708-luxul-xwc-1000.dts   | 10 -------
 .../dts/broadcom/bcm4708-netgear-r6250.dts    | 17 ++++-------
 .../dts/broadcom/bcm4708-netgear-r6300-v2.dts | 13 ++++-----
 .../dts/broadcom/bcm4708-smartrg-sr400ac.dts  | 13 ++++-----
 .../dts/broadcom/bcm47081-asus-rt-n18u.dts    | 13 ++++-----
 .../broadcom/bcm47081-buffalo-wzr-600dhp2.dts |  7 -----
 .../broadcom/bcm47081-buffalo-wzr-900dhp.dts  |  7 -----
 .../dts/broadcom/bcm47081-luxul-xap-1410.dts  | 10 -------
 .../dts/broadcom/bcm47081-luxul-xwr-1200.dts  | 17 ++++-------
 .../broadcom/bcm47081-tplink-archer-c5-v2.dts |  7 -----
 .../dts/broadcom/bcm4709-asus-rt-ac3200.dts   |  4 ---
 .../dts/broadcom/bcm4709-asus-rt-ac87u.dts    | 11 ++++----
 .../broadcom/bcm4709-buffalo-wxr-1900dhp.dts  |  7 -----
 .../dts/broadcom/bcm4709-linksys-ea9200.dts   | 15 ++++------
 .../dts/broadcom/bcm4709-netgear-r7000.dts    | 13 ++++-----
 .../dts/broadcom/bcm4709-netgear-r8000.dts    | 11 ++------
 .../broadcom/bcm4709-tplink-archer-c9-v1.dts  | 28 +++++++++++++------
 .../dts/broadcom/bcm47094-asus-rt-ac3100.dts  |  4 ---
 .../dts/broadcom/bcm47094-asus-rt-ac3100.dtsi |  9 ------
 .../dts/broadcom/bcm47094-asus-rt-ac5300.dts  |  4 ---
 .../dts/broadcom/bcm47094-asus-rt-ac88u.dts   |  3 --
 .../dts/broadcom/bcm47094-dlink-dir-885l.dts  | 15 ++++------
 .../dts/broadcom/bcm47094-dlink-dir-890l.dts  | 14 ++++------
 .../broadcom/bcm47094-linksys-panamera.dts    | 14 ++--------
 .../dts/broadcom/bcm47094-luxul-abr-4500.dts  | 18 ++++--------
 .../dts/broadcom/bcm47094-luxul-xap-1610.dts  | 10 -------
 .../dts/broadcom/bcm47094-luxul-xbr-4500.dts  | 18 ++++--------
 .../dts/broadcom/bcm47094-luxul-xwc-2000.dts  | 10 -------
 .../dts/broadcom/bcm47094-luxul-xwr-3100.dts  | 17 ++++-------
 .../broadcom/bcm47094-luxul-xwr-3150-v1.dts   | 17 ++++-------
 .../dts/broadcom/bcm47094-netgear-r8500.dts   | 11 ++++----
 .../boot/dts/broadcom/bcm47094-phicomm-k3.dts | 13 ++++-----
 .../dts/broadcom/bcm53015-meraki-mr26.dts     | 10 -------
 .../broadcom/bcm53016-dlink-dwl-8610ap.dts    |  6 ----
 .../dts/broadcom/bcm53016-meraki-mr32.dts     | 10 -------
 arch/arm/boot/dts/broadcom/bcm94708.dts       |  8 ------
 arch/arm/boot/dts/broadcom/bcm94709.dts       |  8 ------
 arch/arm/boot/dts/broadcom/bcm953012er.dts    |  5 ----
 arch/arm/boot/dts/broadcom/bcm953012hr.dts    |  8 ------
 arch/arm/boot/dts/broadcom/bcm953012k.dts     |  8 ------
 49 files changed, 141 insertions(+), 390 deletions(-)


base-commit: 161e31c21a5173b9e43e89a1d08e5f8cea9f633b
-- 
2.56.1

