Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252201;
	b=P13fIka8rtCvZVUWAH/4WJAnCOsN3IbstRdfxdlfGzEFWiQybXtaTmEsu8Kqh1Ld+BHm
	 0I1VQeOKnDw+Kp6kfPKBrtxefW5+6vaQ6J1MG5ka1Z2KnPlyGUNZPBGw1N9XFwVLgvoDq
	 IkMMiJEyyUgmeu7h/taBg5FuY2dwTVWTF3HdwaAbFjpxnpZZcqX5c0jNU1Utx6mb2kxWa
	 kKwiu0QTElAiP8tSjBPHmLW7s02WIONqRzKTbLKWUyBE8e1SCAG1Qfk1l8GNQWlZniCJI
	 QrVourZ5B+nlfBwHY1e9yeuEF1l7R9f+HGU0izI0d+NXWnvFfEGGaLLu76GtE53OY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
	b=eCSDqhCM3+/eSF/hswAKvUTmZcCikxOTnbA6q/AFhGUovzFTWM4qhQ59mPFd+0zxc/KO
	 XTfVuKRitnM/BNaxUiJfM/UXxYLGIMHYN5LDq8bM5ElAzFPYm9LvCMYyAhCsytQS1ImVZ
	 6vvb8ANB2iHYTX/+GXuGZP1YRgRG9zyB+8hCquCASUAmEETVPI24IlUaiqkcpHZT42WIU
	 9asOcG2bW4mnEus7/mRAT7iN7uz3XVNrPExZCuA6Xmfh15CNMQzL1aOeXoWQYAzP5vFcX
	 PkKDzPJjSwzQW/NrLydKIRUscT2MQ3z4k3TIe5aEO8pNAf/eNtPTPT+P2lf75M9/6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Snx4aIbh;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248C1606A336
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248C1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Snx4aIbh
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b098d8ce5so89989885a.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252200; x=1797857000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=Snx4aIbhQXt/vUH35tBobuFCVxDLOm+JRxs7yAJwUvIzBPmwINWo2zg/UBMAj8bIe2
         rNRBKmStSWl41lG7d0XSayYM+0LEMcTh9WKlZc4WK4vQZOtlezNlp6phTLdvkCRC0akY
         zTnoG4qNf1+VqRL+aVE7o+/k7HfWJkonDvKEFZcl/MGsesiQ7HZICoFSOTf61jMehBkQ
         AunPQ25zvQtB7vNKwcdPg13GCTzmwhIC8bp0OLnsvIQTqEoCYaJ7OFymNEuME1xgg7Q+
         rePF9kGTn4jaU7SzrJVgFSPaksNnDe538pQD2TVWrDU3FmUDy1adKu47krhhda7X+AUw
         zwfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252200; x=1797857000;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=0Ivo1I2e8RvzeipUCPlBg5ncwpka0GJ+e0XpPspX5y71VM+BOQE/Pf6T7YTcGabpMk
         zURyMkXeHObwb7a9kUzI+b7qZQa+9/5v0meK3S/4VkckzDG20Yy58YOc757lk4dQLvqG
         VpiqF/ryCP2awHTkPQKZYjPrkSdjeuG/yGjvHriTop+TRglYqvK3cYsNHjoGeKGE03C3
         2/YE7ZIFUmv1LhKUHfES44+vii951/68fkhPcV2BrURoGEylhmZfLv3YduNh9y2Bn0TE
         LrRporpcW1MKhAe7k13JbMdFNxcg96Y9eG8j94D7EPKGtjS+r/NVUKs67nwPNgpQz/hq
         WLHg==
X-Forwarded-Encrypted: i=1; AL+hErH5WHNhzfZqVOLjab8A7W8uUdUsq5MrijlDTnDCF2meyKs3q3E/fdzYMA/bn/aQdWLkwSZhDBLIJUmc@vger.kernel.org
X-Gm-Message-State: APuU4Z/x8pWzIh7PZN9GcwxaSaZTpFoYIfvZz8Rte+WbaWo1jZOSJvKF
	7YhIDWMGkbB76ZLlfUKDjl8axPqkMP2LgYRYzMFj9DdQ8lqrpnX0l4Wq
X-Gm-Gg: AZFdTZeuVQwSb/UT0U3d3IRdLvbgicH1Z5U6DRjpg10rcykigVXXMuJmvQbTa9/o9IO
	gc31t1ERfMS3cVMkcITb5dCjcuYbbNQC/hKXnI16/TcgFXjvVUefmjJrxIJR8eW9dIqQCE+ScdG
	1Nnk/o7YCaaJQtzZffMrTPOvLyoL3TR/MsRxPvFkCDZ1vFabwyPQj1f1jp0yupo2hPZLK+aQaWK
	geGMfm8jlEn4db2isffnfBNm09D0mWLwKVBzI0IGdAcm9yzmV6m8jNe08vGq8zVMfQV2EDLzvxi
	3aaZ6PscXNkAn6GrKIfXLe9UExLnayU2OeH3gaHBqc/ZL+mjszIIBloAGHrU3tmc5jMpxHa/nXs
	BBEUo9MurGGgldYVrLW2eP9/tCctqLCB8AOCCTtCrhH0EXsNMx8V3cyLykgfl4dBJeNg2ZP1tvQ
	NFyij9O9V28NSxLJH1FIhiaTXESrG5pHNULWUSNm1/NRXPKJRjPnrVwEoIV5t9kKPPrBqaCDQYu
	XcNb/xpv47JyeermB++qkto/GNTkw2DOQ33osxZ3OEubPYk4j2deomEfPZkjGT3+SBc0jR/YDws
	vTrjCuyBEpykCT0dwoqwnbqiDpvHcPUJRhWPjJC5gR6bDCWjE95XCSYt9nxSheMf8Gbtquq63hv
	1RL3sqA==
X-Received: by 2002:a05:620a:4406:b0:94c:92aa:f9c6 with SMTP id af79cd13be357-94c92aafefemr628043885a.52.1797252199940;
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c0828sm386826885a.30.2026.12.14.04.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Mon, 14 Dec 2026 07:43:16 -0500
Message-ID: <20261214-0315Z-a733-dt-v7-alastair-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, 2026-12-12 at 10:53 +1100, Alastair D'Silva wrote:
> If you post a v8 of this series, could you please also add
> `r_i2c2_pl_pins`
> here? OrangePi 4 Pro uses R-I2C2 on PL10/PL11 for its HYM8563 RTC:
> [...]

Hi Alastair,

PL10 and PL11 are S-TWI2-SCK and S-TWI2-SDA at mux 3, respectively,
according to the A733 User Manual V1.00, Table 18-38 and PL_CFG1.
I checked the manual only and have not tested the group on hardware.

There won't be a v8 because Chen-Yu applied v7 to sunxi/dt-for-7.5
and included it in the sunxi-dt-for-7.5-2 pull request [1].

I saw your OrangePi v4 follow-up about moving the board-local group.
In your next OrangePi revision on top of sunxi/dt-for-7.5, could you
move r_i2c2_pl_pins into sun60i-a733.dtsi with /omit-if-no-ref/, next
to r_i2c1_pl_pins, and drop the board-local definition in the same
revision?

> Tested-by: Alastair D'Silva <alastair@d-silva.org>
> # OrangePi 4 Pro V1.3.2

Thanks for testing. Your V1.3.2 Tested-by arrived after Chen-Yu had
applied the commits.

[1] https://lore.kernel.org/r/ax5oW1ggS9xOpUb0@home.wens.tw

Enzo
