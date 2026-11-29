Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977921;
	b=AX6vX/Iug5Ic/fyGkU2phqgZH3bHH2DHJGE8F+er/U2Dr6Pn4TIldk3zPxTw6U3fPlSk
	 nlC+METMpzmodYVjFM2ZJDxg07k4Jv810kri19RxXoldSft7TBnA6UokMTCjQGVa12iUs
	 SZ47Hq+Ws71+3OT5N31+iVbImCUcp7L+aZE/lf5Vk/fXrFy/RiSzplTS6zxj9E2RSMbLJ
	 9QtBn699TpzobIidqY5qvLcu0/KI/5cilLMknbWPrLWpvSKIbzy4vwmP8rC65uTvY+eY4
	 fnbYVxgsCy0AOQKmEf5QmPm9qpi7nxd2jzYCTJxN9ltYO2axpjDYQwhmY1SPXzWuyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Bw2fxQs9i9ueOuUsAY9FcOn7p3khLe8Oo91XtuncmLA=;
	b=XyyRARvhZIH7+ms1+M7Fv6A6g1jShwkRKrx0BcDzwXouiVJKQDfe+4Uzg2+nL8+tFN4V
	 0Jh1kOPHrwcxzOSbh4hIXHmgu2fp5FxX/vWjby2bXNTkydMLBe4GSKdMAf+FQAx7e+4pl
	 VCgAbfit2c/FF/z/5IVBHOQwa5UKo3pTu7nj69C5gfed6DuLETna9l0c6Svt0yz2nhZzw
	 sgJsVb0itJkKARTzYHbkwbvAS2yaTD1u6oo7KSo+QRaarwZAH7o7yg8rv0IUN9cIlq+TR
	 hYLdzP670QblqOnfaW+zb2tNsVFK6fi3AjCPOQkdnHAGAowgLJcwQJs/Peg4boDbjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bde/H68Y";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40721606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 18:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40721606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bde/H68Y
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1306571266b.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977920; x=1796582720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bw2fxQs9i9ueOuUsAY9FcOn7p3khLe8Oo91XtuncmLA=;
        b=bde/H68YEV1x3Vkqi4CWSnlDrbd1ySgujSJubYx5dfTqWrQn/8m+WY1kMuwqOasbIP
         F4CexmRXqE+Hrxm2ufdprRsQtYXv+NCCPug0BOCmil/m4YoYfxWUGnKJGB118+TQO62n
         adUPAbXGGsvlPHL7f2FSrwLQdu/sLsrszhIKpaDNad1rTalJm0dWa/abtVHUT0PMfjFB
         3a9AAaT1tHCGveciC3n/07zyDAe8mgBWS2VXR4yvvSHmFm8wrgXSmyby7PppF/k06eiH
         eDfD1J2GeEOe01uGGIfQSUIfagnKkazMNCKaf3Y4b92qlr/KmTInjSlMHXKataAcr7eG
         mJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977920; x=1796582720;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bw2fxQs9i9ueOuUsAY9FcOn7p3khLe8Oo91XtuncmLA=;
        b=DXQvJQvb2WHHFvJYWNs5SBBTUDe8ytNZ4Fwn/qRIpDKZPp/XGGY28Z6lOpah3NgF5Z
         HKFJ4VNEfWYkt1Q40EViaJ8ChMyaN9QTzSq4p5USGrfGwY28IJCINe7UOYukXWAGB9jT
         w8UpyLNV6l2NHbjpROUoynatlnxnozrihk7Q66pcBiD+/bXsb+xt+sZejO3OYZ3VkREh
         smlL+avyy+E4maa/bDwH3So5bTV4FybuNT229fZVN+KsD5bgCCzBSJDvXqOgzuEiYulU
         IZvWz7bbh8krRE5EQNtMK7bbxUoGz00zWCstDJEcVxiOYKP2/M5buxzKpXXipyX3NiGl
         PLow==
X-Gm-Message-State: APuU4Z/ssnJ/tpBstXAKfOdamk8pglZgNaacWH+yzkJl0iQIIQ/tKmc2
	X8h9ogP9dG0p3UUSwYyvyp8kiyomIIiY7xwhnrqiP55/MhEd/GUmAqAf
X-Gm-Gg: AZFdTZeuBMj4iFqKH/7SCFgwpaFQidrQivlR+L9sKQhnFZu0ccgFbsKkutVVkfEZ5ra
	uW8aZlYJw9fJf9Cvd8CoNWTVfjSOKL3B6tEKKPhTFSFXgWLeSwjfQqEMF/b8PigU0fQKwubahoG
	CFgxaqK7iMlfeQ6Ho24e2febsvr+/YeMcJVFFsLGxA+olrpanlaAfi34fzI+5lfNSYJQnHsutYw
	2iq1MsK+qEotLRSd0V34d7BFrNDYkM1r5mjwFDTM0SRJI2lC2xw9ACZ9wK6aLLy7CBWXE1QVAPx
	q82FrqVBh9dQPdHsUtTUWfBCkLFmcwF+trFCxAuh8xDOvn3/JL3Io6688m9mvG7RbUMlC+EIIG6
	aI3qBcbhwhdvAsrv3MbFWHj2EsPC+sq0936EvPSQjYYVQQIJYCSBfAFQLfrw0sAtFwnPxXL5pHk
	RLnZioqEl1EQoFSbMpLfJ8MNR1XsYFI+H8d+7ZKcRvkvs/jXZk7bNfpMQQLqAWrxIfOqJ8sYS+U
	yuYkmL3zcdnbLoRPGp35+folBVH6gDSozSIg4woSN9g/4rOgx9RJdJ+qbh8AoqNeZ6+2KrQ75HI
	ekaASs1hVCJSDqoALTqJZupEMGNzB1seT9flqVMc9u+Obv7jgYWdMro34+bMJ4tQVB9do25pQ2s
	cnp8PaooHrQ==
X-Received: by 2002:a17:907:d30c:b0:c51:b939:c993 with SMTP id a640c23a62f3a-c51b939cdb0mr1043920866b.27.1795977919589;
        Sun, 29 Nov 2026 10:45:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 0/3] mfd: asus-transformer-ec: Adjust TF701T and fix
Date: Sun, 29 Nov 2026 20:44:51 +0200
Message-ID: <20261129184454.183355-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add separate TF701T configuration and fix devm_kzalloc_obj() not applied.

Svyatoslav Ryhel (3):
  dt-bindings: embedded-controller: asus,tf201-ec-pad: Move TF701T EC
    into separate compatible
  mfd: asus-transformer-ec: Add separate configuration for TF701T
  mfd: asus-transformer-ec: Convert to devm_kzalloc_obj()

 .../asus,tf201-ec-pad.yaml                    |  2 +-
 drivers/mfd/asus-transformer-ec.c             | 27 +++++++++++++++++--
 2 files changed, 26 insertions(+), 3 deletions(-)

-- 
2.53.0

