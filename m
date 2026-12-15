Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351054;
	b=B19IwhySJhLvlD9qnzwJuVnd+ZnWdneo3oDZISOfJXRoKdyGhYjxAIosShjdTpsr7vqO
	 fuxPk0ggm0pMXxoZk4/nOcQSbJOmRv99pjr1pBWaBbTk1g0hntgY/DNGv4QdQlHLEGbDE
	 Gw/pcld1CFIU4ckljc5WATZpp7AppCHrlginir74wfsvy2nqhrOWDKF1NSPstAJ6PpMIY
	 pXrXfQetESR8P+C88myV2Lg5tMzAYss5dGw5tw97AqkgG6/zIls4h3lM8CiI9YkWwth+2
	 gMDn8vHXKlCiD3ierAOW7FXhqbR4deeqXUlyctHBLivuuL43n0MDLXkOw1InKOaB6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
	b=uKh5P7xyzaHMv5sOrvZYNTKHK7DidYfEia/Pwvph3mrWomSDmwpE5TP37Aj+NazYtGYo
	 PTr2Y3tN8f+1VfE81MpXFJ+Gf2+0ZIgbra91crTIT6F4elOn/4Xh1pa3XV/LZFy3eWkqi
	 kMZ6og0JxhpyEt3Kf5TzWcP5BRLj3JZrUngGxHFdUALkE2k44oP93pDgIyjiflUITYTyE
	 JNGOcudtMP5SDZonMJYbvpKsa9EuR5WS8E5q3SG2Qy5JycJIqq1err7pyRjQm/UtM53k5
	 SgKyvKOK9Uzo06OL8XBlfFhaqUc0wvIGV1Wbaurt0zJMI3Ub744bebxizuSCC6uZl5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lChw8/ZV";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AF6606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81AF6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lChw8/ZV
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so1331701c88.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351054; x=1797955854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=lChw8/ZV0nH51e2XcF/YUjbkkEUYrssib5FXB7KF+sIQpWIQKL6S3UhV/tRKFCgL1p
         O6XdpdSFE0NW+3XbVQcJBcynx8b4LXw+X77kFE7AAt0qsz/bJ8/ScNVCcwqPCDIaqDAx
         XU/WIZlC4H1kY7ElbhXnJRRDNVfqgRHxWrqwX7SP3yTbhYsiyr3MlqxfMaW7NMrnrczb
         o+o2hJofi6Fidk/es/SfQOydf64sMNWTq0fz3aFrzNRwkca+Eug/zKeslvmXs7T6wo8l
         4DtbvjwietOxxUH+TG+unyC5d0ECuABiugtMybKVSLfil1HeZ+kXBfIsAQElO3AZJ3zn
         jdRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351054; x=1797955854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=ylGpr0wFjx5PxIkhU2pjiZR7QPp7paKHpO3gyYf5PlAVkYR45mxvFcPeiWfBoJNX8h
         wSAHuNxLCbF7WHMwCuyQTsSmJR4wfYF5X/ItpeEG0AEAvj7qRANqX2qNIjDDOAN0fwSo
         vVSo0/8jvPb3EZ1raK/ovre+wU4HkpBxQDnAMon6tgaSc4xXewEAO12fBoJTuWRxxnkC
         pMidefLnYEXB8S7Y3AYN+AtR6Hh2ur8amswvwhKpYb6qd11nix5PH0uhoI9BA3ONfCpT
         XTmJIXcFk6OfNjuR+Q0Gx5qXH59r13srixQug/K2wNcuD+bzP/Gudh8iESkkUb5zF5m2
         Av6w==
X-Forwarded-Encrypted: i=1; AL+hErHLSGioRGaM3q6RHpcAjX6+ABGo15PsXIKaZQLBTc4MGNPfUBiz9krsDe/oJqmcIdMN+LlJY9fjtuNX@vger.kernel.org
X-Gm-Message-State: AB4q+uGoXha81UaBObTL1RjYcMkEDBZpfWCSgNnw5gYqY8ObGVcomdrT
	kN6Hm07uPpkZUPse2NDUWu2CCI4+DUVYKarN0D2Ff5Ht6IyybfazzlTM
X-Gm-Gg: AZFdTZfvoH5JhkupW5JmltSmDX/TSipFdSuSoRemugt3yuAs8xIUbPHL368S2o6iUkd
	LKle12IMoC4B6HbOIssReV+2s8JjKrZ/x8gQPSd4WTiu5Rx6aiEV0azS+81U6KjsI0s7a5BJt0P
	6RpPWImG2UHBydq4Np/zdox+Pac58b/9GJ3jnvIcr8hFv+N8ExLbVPEgThoZynVEm24c1qP9urP
	NtHXEKflcbryizBxlDC+/5jrbit6RVwa602pnS3Q4AmIP2Cr/2+OIRAtU/75Z4RH3TVu7aWKMxs
	Vn3ZlKFYcb4xjwG8kgMl0O3ya1P3OWbVHHs3djbbIjcxKZhmfLk4aDF2XSBzfjsrJX++0ADcKko
	WffMDKjzHzk6CE0uQu9bMV6WC1yScmI6SwjVnHAUjhHllZFK1yjx14SYRQlCOGszniS/SYvux1I
	ra+ARze6+TfIG2HGChHua+BD3jvDpZq2zdO8ApWa7kSmXoh7o8haBcBVwAZP1j9E4yGnit2WJGx
	kb8NfEOL2HP4XSz2/BSAZ/LzWwJTLXEd/u6qVg8QMYbi4uD1J6WiJuyLoRlZpVPGbY6digLi+vB
	VgtwVrO/L2ubdJP1vB3MwS9aQ8vmrMp6dd8y2JOeTpo2oeWeY/BAn3G5E34D9+fE4K3dB6SR+aE
	=
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr3179090eec.31.1797351053506;
        Tue, 15 Dec 2026 08:10:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:41 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 16:10:17 +0000
Message-ID: <20261215161023.2055073-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-6-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com>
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

Hi Jun,

One thing from the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators
node, OTG never used): with nothing in Linux writing the OTG registers,
microvolts reads 1280000. OTG_VOLT (0x06) is 0x0000 and ChargeOption3
(0x34) is 0x0030, so the range bit is clear, and the getter returns the
high-range offset plus zero steps.

1.28 V is below both of the SC8886's ranges (minimums 3.00 V low,
4.28 V high). With "ti,bq25703a" the same register (0x0000) reads as
4.48 V, the bq25703a minimum. What does the datasheet say the output
is for OTG_VOLT values below the selected range's minimum? If it
clamps, the getter could report that; if not, probe may want to program
a valid value. I haven't enabled OTG to measure it. Here it only shows
in sysfs: no consumer, no constraints.

Nothing else to report on this patch: the regulator registers and
stays disabled.

Thanks,
Weihong
