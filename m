Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036874;
	b=KuN1ST39vFvFGKlxOnnq+9qJSuegFfpzQEmH7cw/j8Ksp5FI2I6ILv9Ch2N+XktfYKxe
	 XM+y7e66SyG5xWIDSg+fObAUyOISPAd6XLe/1YtU6EcDOUQV42bKwoR0d4eKUAN5rf8BJ
	 ixMVt/Pio+NNXOfr7mIIdCYZr9/P4c4SeN96w05TQPgfaMOfqN9VtgrpyemBCFhCSQyo3
	 yFozoeQrYDf3LRO/vpl3MBjX2fSMRuVVkPGMcvhv6XgeVrPF7ckBAUj8viZ3B4AwDgyq+
	 5jIdLLvggAaA/Bjq4fWpRDiQnbqOVX3e15It3Z0xO3p8neSoal6v0Mp+uswa++rEDnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
	b=g8hVI2TfC/GO8AGWBQP+FfdhIqY8ZB056/0JtH2eRRmFsasPmu1Dom4KIIWnZgzTWMwg
	 HHVAXCzqmluHPoJ0ZKS7druSZ/oJWh+JfRiMvpRSlZehrwRaDio6IAg6p5DrmxasPN0N3
	 tTOAKqOe63vB0rlmR4UYYOHwF2pw4IegbazxCgv1GiBEmFXR4L6hQxXNaySeuDjDQNOyO
	 KvpwPUYEOHnJ9mOFSAGsgaquBd/2H7+hp0QgK/rhXFu/t4NdX/RgiN/yYVGhKWVgrfZdW
	 GYaYNmftePc38+E3+DPg5I/dPXaIvCtPp+kPme0Vt7yFGoE40mdKwuLer9OrwKho17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0lhnIN9;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5480606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5480606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0lhnIN9
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-980c4258105so5863430241.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036873; x=1796641673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=d0lhnIN9lGcfFvhnBEfrkiHgHyevKBNZNWGIxHn4ka9b8L0x6RcX3tvAMvWIw7j1q9
         fFQXYbRUPDVg5lF/28JdMxYaC7FFQ7Oi62OCG5NspBqllD2mkWmoIFLDJ/HGCepcZTRB
         z9zvZEsKsqyx/Ph8BUqYCc84HGy0/ixtnWcoL7ReyOStF0hC+8zycTzeRjyg0KuPqxNk
         EgN26i4Q8nkD/52cgeDdff8mqgXBSX5gj8ej2++MdsfUADfqxMlAmQc1uMcjI1O5S9pI
         Gd7+tI+RFlu83tKv4jNK+1cLx6pgEyDYlxuFHk4J5uSWO3vwOzDsuCIIn9O0UctXU/tv
         78cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036873; x=1796641673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=NTwVTCBzfHG04HWNJPMXS8AK4Gle4v5oFQuV2lznlTaF80X/5yRmXryMuqg3AOBsUo
         IbAeUZXFxMi171TrIwkP/WIGOz4r5xY79pxoO2JAjuWTC1tbJnza3Q2iJQJvtNt84dgV
         7I6rdJ7tiDlqKNhVXPVRI9ZtM3KtCttrbiK1UdnlmGt2pOMN3OiPZLx1BYAvNrZPKKMT
         Ou1LuO878gpsVUQjDgFSUJwBXYLsEB2JF9GgKHU8s4da0p+1Vqd/qK/5B7vDdNgzY0jb
         NZfO7rIL64PmYGaJZBLo8ZcwZ4z3nJb0LyKJ87qzMKwRBOGwd8/HjybpN5m+oMAQfsdL
         +QtQ==
X-Forwarded-Encrypted: i=1; AL+hErGGs6DlPr/wyXfBM7G5YfKNMosFUX0ZoSMazY2YPia3Hyzwfr0DhgzYvndqDyJbJkqabm+0pf9r0iAs@vger.kernel.org
X-Gm-Message-State: APuU4Z/Uie659d6jUK5aTxxlmKJhW3Z7AW8Jilh67hgP0sHHFuEGoc5E
	eh6i+hB09qPQYQQ8PtK3y0qghsPCbrD1HUh1xV13PKxAOuMTs0yp/YIC
X-Gm-Gg: AZFdTZdyMxpgGoCvwVnBX4kPu4aI5fqHOrqCjETiShG1ZsElTl5JhI48imupDTpZKv9
	B+a3sKqqH/s5NQLKUfF8+XqgrS7mlS1Iem3NnLx42O9KdDLgtoPnAzcz2DgahjbYgbP1ZJLTbmG
	q9+bZfARwoGHtAWY6vVrJKPHkdF0TAoukBSpCYt52KE72L89EJlKK4+ymQPsZv/01HO2IacmY5l
	dRAOwb5KNLA+doG5eVzFQm4ElfiwcX26A2a+muVqXigXdmuIKC7SUfh8AAJkFO2dan4HIAnPbmP
	wQZJKmtqDtaipYP9pgx8DNC8yVE+pE5P/3nxevKo610K+5xy44103qG/blQMXJysUzWJLUGufhA
	VHqb/+1hEb8nKxfgUYaCqxSfdkGSIL7KthCpojX/kPc5w/0aUSeKPf29lGccosDlVhfAcVOBP7W
	T6NEdRMvmQlNMmmzF62gRP5AKzZXoPsD9eKHPAlbfYPR1dBl8yQAnrEivV81oL0hos+oqcOQzp7
	CZ4dD87bzDZ2dP6+1m8AfcfA71e0g2x1qJeylC9spQPa+7Y9DBeGEKWjfBdyzlNBeRpbAETeJcM
	7Vles3Mu6PHaGAsilh+pc/grQL6GXq9gKiIlccV+vCETIb4NeCh2DAmxqawj0zLYx4ydt11lhxh
	0Z3Xqqgh+JMNhglgwFiSkt1gtETk2YtQTeNPisssVLmPoZn1xt6ITX/cKXfSE5QAHijpInQ==
X-Received: by 2002:a05:6102:604b:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7d7395adfc6mr17214431137.22.1796036872818;
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d784b3sm33583930137.2.2026.11.30.03.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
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
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Mon, 30 Nov 2026 08:07:35 -0300
Message-ID: <20261130110735.44699-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-a733-dt-v6-03-reply@gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com> <sashiko-outbox-236169@kernel.org> <20261127-a733-dt-v6-03-reply@gmail.com>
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

Hi Enzo,

On Fri, 27 Nov 2026 13:07:20 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> Vinicius, could you check VCC-PM on the A7Z schematic? &r_pio uses
> reg_aldo1 for vcc-pm-supply, while cldo1 is named "vcc-pm-lpddr". I
> will carry whichever fix you confirm in v7, with a note.

I checked sheet 7 of the A7Z v1.10, v1.11 and v2.00 schematics. The
connection is the same in all three. The SoC's VCC-PM pin connects to
VCC-PL (ALDO1, 3.3 V) through RA13 (0R). The alternative path to the
VCC-PM net goes through RA11, marked NC/0R. The Port M signals are
labelled PM3_3V3 through PM5_3V3.

So I'd keep vcc-pm-supply = <&reg_aldo1>. On my v1.11 board, I
measured continuity across RA13 and confirmed that RA11 isn't
populated. ALDO1 was also held enabled by the pinctrl vcc-pm consumer.

The "vcc-pm-lpddr" name for CLDO1 is confusing here. I'd rename it
to "vcc18-lpddr", as on the A7A, without changing the supply.

> Also, is no-1-8-v on &mmc0 fine with you?

The A7Z &mmc0 node in v6 4/5 doesn't have no-1-8-v, vqmmc-supply or
max-frequency. I'd leave it that way.

On my v1.11 board, with the v5 dtsi and my A7Z DTS candidate, MMC0
ran at 3.3 V and 50 MHz, with no 1.8 V switch attempt in dmesg.
I haven't booted the v6 DTB on the A7Z yet.

Thanks,
Vinicius
