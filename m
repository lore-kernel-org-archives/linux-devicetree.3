Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681643;
	b=aFGKs0QSf2XfvFqgMwk71HppIGxP12LCydLDZ+f1VVeYb/B8vf+6druFi0aqrenVCOee
	 hVzSEauNnA5ToVpBVtj/ahiSQWtEhs/3YzLMQAd4BOeEdaIH/6+keNAoMj3Bt/5L/BEr3
	 Ebo0X1h1SFrYGQtN1GD5sI7inPyzkJHpIDgCLDBDXujlOb8DfrVVZ/I+KpCF6kAhLqY0M
	 PNVVlD7ZYycPtoWoZtpHjXu+mV6R1d4L5QkEvQa4VxEU/5RifRCh6lCGknXVfolDuNwJO
	 C8sRswVVrHVjR0+OtQhue3tHw4jBAdL8Nk3LUI4buGXajHu7A0kgHus1iaNshKoeYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
	b=H7qb6Jk9Y6fwrPTHtSTHYsmOs9bLNvb8S+czjpzlW07Ca7wotDlU5JsnHwJtOhfSUcLY
	 Do8OMNOcgi5SzEakImffSXKzIDlt7r1LiV9BAmzrP9B2IeBO91BJ3R58OFHP7ZMuWTde/
	 IOx6Zxn4vI7ea7IR4AHteCJyp33NmaFfML1xQQIOf0w6mStqihaA66c43q+SonafGuhTv
	 Z3WDgCvmqizGYJsSW9klQ469oJ76SaHggWFvSErAPPCy6Vgt6MYyr7h+hEwPhwQnyQ1NC
	 i9RGF3A8M9uFbg755nhRxFa1zDDkGorNcGCIWIGS7guKBTCELb+ireLanyAcFvcytcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emkhRsyq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D282C606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D282C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emkhRsyq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so30318015e9.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681641; x=1797286441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
        b=emkhRsyqjx1naKzM5tRkegnfUtBXNT4dS+GX5coUK3eCVvb8k36wwwFzFCljyqnymD
         dXW2OptFopfAcU+lMFQVUmYi38i0nntnkA0+m/zDvBcjxdOOByRFo+/6G4BCtNq99mYS
         L3L314cy2I151rZorYgfmjPtzpdvYprBLil54VBZR1JsVUKNBjlotmJOhppAxOn/8bgU
         U7wkRFR+R7lCX1AHKkMBHmw5jE/WUDMhlEAWdaIqDC6nnRGyMFKANY29BbsaxFvxGHAT
         VpqUGvmw0X0YI+YlJpWMJGmsbceHbKaF3E4o0y6AfalHw1IDg0TE0NWTTrQBhiNwkzUA
         6L8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681641; x=1797286441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
        b=RIaH5RxnM7vWlKuLJa8dEHamLbJBdu19efrxhlSyqVe4a6NvA1ODKNm/x3aoKFZt76
         DfA+jnPCDqqhxxfwJ2i82cnHatiwdP/0zDhGA5m1trj7ib3MXD7vjBlDjnuhk2MXLE6H
         Cn2qfsRKQR6udwetmr/ljn++9wD/8Z82848/SWo7zj80ZqiEH+qRioXi8BYV2/mE0/Dd
         Ir2vs/k3ddyRR6Xb1h5PxztAKs/EkAsmAZNReFshkRnsLN2J7FOPCXPcExDQZHDd1L2B
         +FguM0NDf/xYIwRQROWA66eT71Upvw64cDgKrhLg6RPKxK37oOEKH8eW+ehIJZe1cXtk
         aqzw==
X-Forwarded-Encrypted: i=1; AL+hErH99OCb+4M/V9UX6pkh6othIzTJQ8bwNbOmjCDX+b4iTy49AghVLBjlq7Wtav/ytmQFMiS/WGfg2G4I@vger.kernel.org
X-Gm-Message-State: APuU4Z8aNugjqPk5B3e5PeGSaUlnErv6JaHusohJtLSsvu1hFMR8ZuiO
	Er2uZbg99hFM5Pw2Cyc9rzqSTNU0Px8TBnoqMRedw+4MzkWsv8EJ9ZB8
X-Gm-Gg: AZFdTZfARnxoNYqBmqlG+HhEG4JiQOwQjL5EJr7zM+KQmFxvx82CmnJYJ6Sod6DaZKt
	sO9V/qq2iXFff6yJbn0sKsAAzMwnr2/eFqLPTs8tlgmrG4wdvI6X8KFnykB8PlXocsEJy+Fy/07
	nVp0RaAstbIigktSTFiz6FYd9tCc9FAtMi8OGoDZC1wJODKU9pxU6xDMSCI2tphSsVckU3if/Nw
	ABfo8eM2bcg6b3NpX+yaRL5FeMvBZDXPRK1ZGSpKoAixQpz39NNLTKjs/nQ3fr0NnQzxSxL46iY
	g8DWDdqSuSdxrzexQcc/j8uuLV9NHBdpC2gMWtZXvR6yCknlrGFsCm8LnGpDesr1LL/llrxHDgN
	dRhMNYex1W1J8CrCmdSRccXDJxUqAw2YSFWCImc9f8ZsSy8crHYcyhK0QTkc2RmdklsJDOid0zJ
	90u81ZKN4MV/QbXuBpylmaF/GA+UGZ06j2NWF/mY9T7UDN0it0fj3cL+OrN6zs4TL/P/NYSfK4x
	/uqdvLkZvshoWZrawPt4nbC2vuOByfxoNk8tJRIHtrDSafIbKJsQLbSW2BzDwslX6z1TmukoqVx
	+w2E//8YnMR6uTXt08KvxReqPg==
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bbeb8bc0cfmr240481775e9.8.1796681640954;
        Mon, 07 Dec 2026 14:14:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm20877065e9.9.2026.12.07.14.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next 0/4] net: dsa: b53: BCM53134 reset GPIO and 2.5G IMP
Date: Mon,  7 Dec 2026 23:13:48 +0100
Message-ID: <20261207221352.64396-1-wafgo01@gmail.com>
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
Content-Transfer-Encoding: 8bit

On ASUS RT-AX56U (BCM6755) a BCM53134 switch is connected to the SoC
with 2.5G SGMII on the IMP port. The switch reset is a SoC GPIO.

Until now the IMP link only worked because CFE did set up the switch.
With these patches b53 can reset the switch from DT and set up the
IMP SerDes itself, like the vendor driver does.

Patch 2 changes the reset GPIO to logical values. The BCM47xx GPIO is
marked active low, so the behaviour there does not change. I could not
test BCM47xx, I have no such board.

Tested on RT-AX56U: switch reset by GPIO, 2.5G IMP link, ping and
flood ping on lan1 and lan4. The board DTS and the SoC side
(SYSTEMPORT driver) are sent separately.

Wadim Mueller (4):
  dt-bindings: net: dsa: brcm,b53: Add reset-gpios
  net: dsa: b53: Get reset GPIO from device tree
  net: dsa: b53: Allow 2.5G on BCM53134 IMP port
  net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

 .../devicetree/bindings/net/dsa/brcm,b53.yaml |  4 ++
 drivers/net/dsa/b53/b53_common.c              | 43 +++++++++++++++++--
 drivers/net/dsa/b53/b53_priv.h                |  8 +++-
 drivers/net/dsa/b53/b53_regs.h                |  7 +++
 4 files changed, 57 insertions(+), 5 deletions(-)


base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
-- 
2.56.1

