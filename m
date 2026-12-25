Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208229;
	b=QjrZHhKNZi6+HrgTaoWkMHK7NjmbNRhzBdTXaVZpEeUN4eMUXi8Ih61Xpun4GZOr1gDJ
	 Z2zT5jfauLsP9KFvpvi5rv/f20IaTKIx2gPBPOvxx0lypMiwrMg3ons2M6wzZcirLfF/h
	 EZnKFjVXjivgq0pCara/UcYWCLe8kzaj7XWgTZBHQD9f9m1cgYUN15KlDt8olr/HuERwB
	 glCEHh6wZ2isegXfS3n6Mr7YTnp07wOnIQw8uRPw2JwwmW4eFW2a0tuERBIJ0b7K/nUXr
	 cQR+0HoU62lZkTcNGz280iZ+dVKVsci+85apKgyzDN8K/COhdaF1GS2IU6lfZltIM7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
	b=SfX+1izOdszNLCDcht0x0XOX/XpYi56vHXOBHAW/9TWttTtlX+0/qPu9pVUEQC+cRoxv
	 LSbfcbo+u5Nbs/mT3Xp9ZC/3fwjSmdiXLubF1lwbhqyUUlG8qJ96e8jLKVELmBpTtyC1x
	 wqZfkKm1wUpuc2PLcsWdduhqyFGxVte4vSSWsfvkwNAb1c2e9iA3KXyvcQ1dR1AXhyelV
	 PedsAUbw0yJl1lDRP2yIuLjsWpw4z3xyVTyYlnhIuAFoxnZ7i4xNre47LMWb0Kr7gdRXw
	 yWUh3uc9mC0KGDzTFYhmpj9FEo9wpeSmoYzskDuZl674aIZrOi/DMsMftXdtmqmQnlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n9FW/0LG";
	arc=none smtp.remote-ip=74.125.229.130
Received: from mail-dl2-f2.google.com (mail-dl2-f2.google.com [74.125.229.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFDE606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 14:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9FW/0LG
Received: by mail-dl2-f2.google.com with SMTP id a92af1059eb24-1b345449fcbso690252c88.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 06:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798208227; x=1798813027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
        b=n9FW/0LGRWuNs34Z89iiXzCiLHQezUwg3kz60QSW2ggeUzxqLUWQAB+1QhNvJHa3vL
         zoowmWUPGANBDVIYeOmXGjavGF7ejM0Jq8MRJ6c160fJ54tyU4ZlodVr4JoL/v+6dsyw
         hIZvEXqvS21CXdPxeYHCs+5DLBEIM4oWntjIfoS+Oboo7phuQdGNH520G1UwgLbQP0qu
         Xs/wnmX5Bml0FY4hw819AA76fegP+RVN3LNdoJCwziRfY+FUlPuD6FGW5xTsKUeEK2PZ
         lKwmwpWFIMSYMrBB5N7cBxilNcn3zfWUPpQ4SuK4zZovW2xkOuCXCdrVCOpcaMKHxoF2
         gHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208227; x=1798813027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYUaUfahiSLQNXUMIAfPVDJAlfJAJOttWXOr3rhTq/M=;
        b=GIliQ7gklJ+dv/PA4PVEmfkrg7s6DD+ZprBWzIVFOyDQ8BknnS0dCZj16oJLVt4s5C
         ZM+nd4maa4YrYKqq1nYnHGvoSzxsn0vGVqmATLGJtcKXXgR18Aqs48K+yzEJgXwoHA2/
         aRzlxDRAmkd8PDQO1qGGK0iLQRDQyc4mr8mgsMyioJlstwXpe285xPpEtuQWFgIi4C4y
         rsH7yHg6HVTiYXaXZTUtO3lKaOMB55d2uRgf6bJ9jxcWewqfKSWgwwhLs0ocDfIH9SlR
         ghKWDEFD0gGHSRJ8/F8Q1Ichzwlzl7RUNbYe0ASj7ziO4xBKpsAc2tF0R6Nm0ZRmeKo0
         TZ9A==
X-Forwarded-Encrypted: i=1; AL+hErFOAPOsG99XUZoZbgJG/cFUQHNpDWN4VCRh747tIga0aHtXFLSR3Dfpe5BvoxLwTwGtwwp17lhJTan6@vger.kernel.org
X-Gm-Message-State: AB4q+uGO9D2sFicKVufSp+j2TGS171HeC/fdYKXV2bPTEyKK5cLKfLUu
	XUv6sC4I8ipQ6CCCMxshKoRkjzzsekaeT0XYDjQDl6Vtwbw8x/xHlBeX
X-Gm-Gg: AZFdTZeDo/s0vpdTIzXOFurhw44XX6UhNDNGzQbmhNwNa73i21evq8dt7vgsuYeQrYO
	yTerse9vS7DJ+wxlUKYQqU8OYO5FOdaJMzf41PaPc36UWxKI5MLw4vg3Cr0RaCunqSMlyKgUYCW
	Qzj2huOVbzZWcGZCLRbVsRYI38YTIeTeTEFZUYULvofGLjI5ybomZBr8+259FFOZjLkLvIiX09b
	EZNQkiZpKe03n5b/VKD6oTasZIPo95yFLztINa/TFdocffznzVX40/aBAQaV5Jx0Zo2OvryCrgC
	z5G4CT4KpZfPGjjeniXvRGisLckYImbQbV8Q4T+EbDz7B4mHP3EPg+/8GtFifElNQyOU4KOwCHN
	bY9iMFo+X+undKR+9SUkn3reWQDrZAk7/XLigiqpSn8ZJP5kIjNaRp6orN6+W2jXmHdbO0Z4TjE
	hwa0E6OtNbbomDVAqVRkjZXbXROMlMXEP/xhWLqr1+L/aVoLfXCtE5W481i+4ah7QUOmAHQqBWl
	yfuQ2f46herkwNOW1naiWYFo7rZ3lKMtZjcbvavB6yYqsYLC97pRv4ZhuBdZ+5nzaXSbyT29LyQ
	es371si5U/vM4NzZC3UexFAd+beFMZEria48du77KCcAYNgBtL1JcuBsKidDrzcnTC+Z/tWLOdh
	NpSVo/vi75OHE/W3+
X-Received: by 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38b278d05d0mr16050280eec.14.1798208227261;
        Fri, 25 Dec 2026 06:17:07 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.82.61])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm25461624eec.23.2026.12.25.06.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:17:06 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: krzk@kernel.org
Cc: abelvesa@kernel.org,
	andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	sinofsovereignty@gmail.com
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
Date: Fri, 25 Dec 2026 14:15:28 +0000
Message-ID: <20261225141528.3199-1-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179818791250.33409.8045880435910108462.b4-reply@b4>
References: <179818791250.33409.8045880435910108462.b4-reply@b4>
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

On 2026-12-25 09:38 +0100, Krzysztof Kozlowski wrote:
> This is never part of the commit msg. Please read the docs again
> instead of relying on LLM telling you that.

I'm sorry, I should've cross checked manually. I'll clean up both commit messages and fix the sashiko-bot
findings in v2 after re-testing on hardware, manually myself this time. 

Thanks for correcting me.

Regards,
Bhushan
