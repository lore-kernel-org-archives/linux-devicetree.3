Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377115;
	b=zHtD4w5gBsRGterUJbpgHtSp+BKS7wZNXb1FHCRzDlw3kmJmq9qgbaz8/5TiEWLqt2PO
	 YAD0P9xqfx4wFBBFCZid3TKeruTIrCHFOPlsaV/WUSy3Q+MLinfUdZuWh9mFJlzHE+9PG
	 JZ2FqwyiBDlRgoFC+KhDRPcW2rdoWKKOGFj7p7FoQakWpJ4xTbgFkte5SrtVJBLAMSre2
	 YrvbgClBh8P0MaQs0sASZmozcS2XhuKqOrA+UbZAM1Jmh3Ixukm2yHmYPUxvxKWXzQbB4
	 gg72ciCq/bi7qejD2JfNwlGwSzR7VJkDEc0L9rP6rnXrug2ugaDlJxX8OPF10wR6i3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
	b=yaRkIwmVl7bCeKZgDNUpbKO5jsvAYc41QX00urgULCYwlKy2kaoqXlpO6HDLzdjPMnLN
	 fcEFhb0YHaW2cVJTwTxGmcvCAqQlBZlIc4tYUfMPGdoCoTTsISncsGPNnXLvZfzlNw2IV
	 dELy+K61XR2R/bv7/Wh8pdmILv2aUJs33QMFcLEqhh7sNuJXsjkCMWahjAZIKBdvUI1n2
	 O9mB0RLA+31+P+HEXcpVMLX1NmIvx4VnfZgGjZl5BcqkMh1grIWGbyc0oyZvU/Wfx7WC/
	 3AQXyBBmJ5mxm1IR7lUkf8g13aBS648eIfuFDgQeGx1iLLTEg1IlWwNgC9VRfaH9UOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YAlM/8ug";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1FA606A320
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 13:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAlM/8ug
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7689796eec.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 05:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377114; x=1798981914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=YAlM/8ugJOGkDo9cpyDBBRveDYSv/xUCxXjRzDAXVAR0SsWGKcZ/SmIMeoDYlnlTeY
         WcRO5qKPHuFoFRhjEgFEKo1Frr4hbqaW+33uPS8LtEODXbOXdhxzhusYyCv9HVsmTfzN
         fQnbKuJat/hGX3lFv3aUbBCPmEArWglpVrcrGc3RfHLymqF7AsHa8Q8I++ZRKQyhVN7A
         kEa1R5YW6vQgelb0v8pc26rr3gVLkwmMc8XFHDEkl73lVT8mBAY3TnolOKkANrnOvHTj
         iGuWXKfmseiTY+uz0LLftKuCkD+6mYRauxfHaGrEyEsEICebwBESnOnFoCaWdca1GXNb
         Qb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377114; x=1798981914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=0k3rWHSeCgIy5BZTNM9qYyHHwhDL2qysRhWdhlNzQoJ6nrIyA1e2CprP5/FORT/iXq
         EIlcvlJpuF/v5I1Sn+8JALM1n/Jp1Xt4l0PCmQR6wuRGhI6E8yG8l2Auj31djkbBMR5I
         L/f9/HIT+QYwbQF7/v2DTe7Zwb1q1I6Dl1ptxq1jRtPLSxIvh4zhGWqX858Kxpfvkqqs
         quuMHf6+RBp87ia/RKqYhv5h56eVoujfpH5XmOluplUDdA6rQ+MNEPPzMSr0hGRoBkfk
         ffY2uC+jVzKt21g73mkhh8C9E0kwIlaegbjA8zh6BXLmCzREPYTGkHNnn5waWot/Kllm
         xrrg==
X-Forwarded-Encrypted: i=1; AL+hErFGpZp/wyvwrePWGaLxqIcPKniYrT+4Rd43SSzpGJzPn4rtjMhqlQWF1wm62zm9lnDEp09W5fiVRWpZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFEryEssvnkOaCBBswfGN6Z6/6OTO36nu8szrYqiiDlXLqLNJTE
	30pS1aWP0fxAlv+m6H9fI5dZTWnarnhtRMkbpXUQoAtJbSzK/ypgipCm
X-Gm-Gg: AZFdTZejEQ9pdoW2aBLUhRf6ufoMSkEOVd7IMds2kbK5w6sGHaP4D2zdTij1kR0eA/X
	Y0758Hev1e2fQ++CJ6QH9kcDadijqzMMUwY5CIAAPt3IhlPiPGF+q+IfKr3T+p3kA4aKVdvbkow
	cYF7wHA1V5iD2kauzVpNp5PoBxcxBKC6xx4oER86WrUoFk1XHw0faH/QO3l71KzslP9qkTFL6sR
	h7PNLPHvfX5AfRyHNESdpqaPcuhqoyCltzS3F0Jx6vV927MZ/9QWG0y1Jguhv+Zj69pcMARw1bL
	VpsOavbp6EIr5nGbM7DWNZHZYORYGogebjMI4s1K+oISzcxXn/T1A/I4pZMXoSZwMHWN2lBzXtA
	JUYUAI99OeGVFn1pXzEwpukH8DvgHEAom7DnBhtvYEmNTWQk3CvAieEuLsQkiJ6MWQhocis6+Xn
	n3tJ7hKM/EZwXobkDiCYIb8shpbyPSJabhdpfhCo3DexsCNK63t0qz2wxeHB/0pJuSuKmzTv0NE
	nCiLDhxiHjRzkb8ffzUmtPAPlXaFujWVvXASsQGXb2bNdEsuSR5MZV0umKbibn1oR4UzXCcwBLd
	DVdHWWV3RBp1mRG8dXIznOVy0F754cengNheqovD4iFOg+5qUJAXf0OslgXSzkT35/YGbXq1l+z
	dLSA2M9VdHkdBfby1suwyg4QtRAwmfOTJSzp75pr86M/s74B/8qv3YFkh7WitdKi29yH4oqBdJe
	dl3/h8p0kbrA==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr22670265eec.6.1798377114192;
        Sun, 27 Dec 2026 05:11:54 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26402538eec.13.2026.12.27.05.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:53 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 2/3] media: iris: add mahua platform data and enable qcom,mahua-iris
Date: Sun, 27 Dec 2026 18:41:47 +0530
Message-ID: <20261227131147.320-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261224163612.294-1-theflyingrahul@gmail.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com> <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com> <20261224163612.294-1-theflyingrahul@gmail.com>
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

Hi Deepa,

Two more findings on the HP OmniBook 5 16 (Mahua, video-firmware.3.6 from
HP), both with local changes on top of qcom-next:

1. vcodec0 works from Linux if HFI_PROP_CORE_ID is 2 before
   HFI_CMD_START and 4 right after it, before any buffer is queued. The
   firmware checks the ID when the property arrives and again at START.
   H.264, HEVC, VP9 and AV1 then decode, with output identical to a
   software decoder. This only goes around the check, so a firmware fix
   would be better.

2. The encoder needs a larger ARP buffer. With HFI_BUFFER_ARP_ENC
   (204800) every encode fails with a session error when the second port
   starts. I tried sizes in between: up to 356352 bytes fail, 360448
   bytes work, for H.264 and HEVC up to 4K.

Does your board encode with 204800 bytes? If not, I can send the ARP
change as a patch on top of your series.

Thanks,
Rahul
