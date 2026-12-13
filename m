Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143478;
	b=bCH2H6pO27SHaA7IhzRvYUINvHQpvAEzSK1xNaHZWvpf1CVELTzQfgBW+eVPZPz3ff0y
	 1k2q5mJ+Qc8rkPBHmH49mmvqcuZl52mZJ6Z1c/FeKfWfqp3BtUAo33aucQeC8t4LKnYlG
	 Mg5MejtcPUneqA2YPuh9epKulhkZ7ufyYwjy29Digs/J/LIDsWL/xfH8XWk2tn/i/Pglp
	 MakdMU8rW5ANoaBn8lnueQbXTA0icZ9jAgSgw6JcGMBmKLiA6dq8sl8mlKMpg40M52DP5
	 6L76MnDMxIacshtXvCamWu5uJxPUzAwRmzYSVoL5ny6AKzHx5fv7vpod3KhyVCjGvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
	b=GPCxYQHGeee33wfg44RuzGdaQSxOD0MS072KeW7jL6AudteCPVX8FCvqcJmacgq1IcWJ
	 4IAToUPgklVt+Q4/sLc87EnM1xupZxkUNwe0JzXeBWD7an3ZxRUXyOW8LhKoRJ9A6XikV
	 lX2i3YYP8oBJgBN75yPC7GjFP8qTicfUytVKV6nufZCqM3dl+FP5nBssDAERGtbMgm+7M
	 rQ9jz06aM8dlZMCnortCKX+e0/kYMyMCODegvwcEr76tEXMccjt2Knhd+hODxTEu1j6bT
	 FuEpGquWwJ2rhlt9f3iHXG7IxfAUL5N7O6c4E9JNfxHo/7B8cA3bCTwMJfScWG2KAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2AClZnx;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336F4606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336F4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2AClZnx
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso3355242eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143477; x=1797748277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=v2AClZnxf/ZW961iJrYinCbe3elqGQ164zLVfIHjdKpJDDk/1f90N9JQRZk2qQwmj9
         MNKZDkErrcto38Ci33b7JWCaJ4qXzwAVPwADYM1frbNzhUrVHnv8Fn1vAhut6ALnGdGR
         kzhdE5/MWOeo+w+nOf6RXA9VnjSp8T0/5aPwtf6xe4/9pIh60IXyG611Qm8q0j6aP4er
         9FMXmtGz7fCC5iJAynWOZe1XDSnK093oJcw12NHzG7Ecnj82YVy8W1KP0AtwtReFeQCH
         pI+rj5a2Ko9ExyYLctVuGXVBSem7voeb8HbtbFtYGTQJSOPjr6AetNbV6whsTKHhePKn
         DrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143477; x=1797748277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=XhsOfig6wNL5+lGOHZnupYqpxVhf2VFDSk5IhbcOPXxYSMlQD9eTr+mieRdGPSO4sK
         7167E+i+cXC3WwS4Hj+IqHRpjjJgDd5JshO8pKrZ+Bf3cz8TcgcXKEsxFePgAtue8eiX
         l7msXurc7iOviNMVB5Sj2gGwVgtVNR024ipxrYbjGbC1tHjfFrzfh/kE0HOuYnHDBtCF
         vhhfAiUX+47Nw97GTCKUI7mfG7EivbS0y2ZimKViXDp9ZcgPITMXOi3rU5FjXWpFkU6+
         MgE7iKGcXMuTghTS7cTgT6bS9e6uRs+PUmrJ2FafqFAD0DtAqMnEdEGq6VDm8IuCXWMW
         CbZw==
X-Forwarded-Encrypted: i=1; AL+hErGr4hKEycaV0EEJmMcVP8dZp8jm4pMHLFMzTssk1A9cAglp4qXn64NN4WBaEQww6ViNRbg9FbryvTck@vger.kernel.org
X-Gm-Message-State: AB4q+uERtTbEslFzFJksym3OeUz9OjwE2qU9sCiRHScWwn8YdO/jXbr8
	OnbYDcP2oc5axYLD2fQmgwwYPhhkjoDFzRwTmbCnA44pPw/VqoK3M96w
X-Gm-Gg: AZFdTZdaZLw9GQVG/i6j/Dq+X+mNbWKWfmv0BVD3J+UWnatuoycPnEUhOzubfyBXSVk
	KMjrbUVbRIXur0Ha+CC7w5bjy1eCMVrIcY19IsDVaR4SFJ6ip0t25E5kW2wvjUOOE/ye79yC0yP
	eqmURsSpTEdYLog0zyOFQ4KJ2TeP6GMMweAWBZFw9WS+GTopksQ4q8SCd8vi5ZPY37fvuLFert2
	Mitxl9Gwb59BvNUIWCCXdpjOL6KI9JDUIZ/seLUcb0bcJZLWunKtMOGNEPLR6ZOVWPiyiGDJ3Nl
	6ysG/cxfcbAaDG1hXC9jMGKrFcn5d8hIpR1UOOTKh1IdHRC8v41zqaFBjEvL/sSlAmSyMGgJ8nT
	RD/voOZHHH3iKWfuG9SblvfQSc6JkjobFvwRaTCVi1MJD4O4sbQWklh54+UjzC68q0Oy05vbB28
	0Tw1N2rDK9UtmVyxB+++dpoXHsfJhsBibNgn47WHcozW/vj8udvMb2y4krGE58CySZpUwDNhUUe
	2dvazDqMLp/8doCKzZ+NPiPdgi5qJJRppjsDlytz8nB+0aat0bGQTfbDZx/wUZrCqcqbXK4UDzx
	9RYhFbDBQf+SXYhSD3ZyEmkvhH/TRpKTQOjtRIRwNDQgPxV4NK7AYlVujKd7XfKwB5vkCvgz0UU
	lfgSi+jWkMVAeHyuAgljX
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr2865546eec.4.1797143477157;
        Sat, 12 Dec 2026 22:31:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm25165238eec.6.2026.12.12.22.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:31:16 -0800 (PST)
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
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Sun, 13 Dec 2026 06:31:00 +0000
Message-ID: <20261213063102.1815983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com> <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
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

On Sunday, 13 December 2026, Jun Yan wrote:
> I'm happy to add support for sc8886. Based on the datasheet,
> this should only require adding the chip definition and
> updating the dt-bindings on top of the existing sc8886s code.

Thanks for the datasheets and for going through the differences.

That explains why charging has been fine with "ti,bq25703a" here. This
laptop doesn't use the OTG output: no regulators node,
REGULATOR_BQ257XX isn't built, and EN_OTG (0x34 bit 12) reads clear.
So the OTG register mismatch doesn't bite us today, but a proper SC8886
entry would let us drop the bq25703a compatible.

I'll test it on the laptop when you post it.

Thanks,
Weihong
