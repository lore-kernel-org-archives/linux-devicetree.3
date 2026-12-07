Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631211;
	b=xWSR2QudLrzZYyIOuWH1mgT7EyzytrHLSNp7oJ8NqYpxEbG0fDovBOiJVGjf7YGWxhSS
	 45Xkkuc0DLG4PWASCQ2CZGy5VuoLyXZ//pG1mwPl6Dw+CZFKgRZLp02U0X4DT8MOkI2/8
	 jLB4+D7itvESNJmsrq2OB4BzXlhgwoOKNXgWrIf4CQClWxECFn6Ut34hIymmsHES+uYcC
	 uBgJsR1ttOLyeMKu+7vHbENL5mr3Vp+PWwzWKy7x+PZNXvhtDuUAqz14eOa4ymODF4lfX
	 qiFrzAKSTFlNBLgEnS6trTRdG2pWHzGvuLiLxV5JdiSwmu8ns78UUMFMN9Ki2fpM6FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
	b=P8LdWymuFIhXSlIADOJKUwUF6jzMTH/qvW1yOcVW+xyxDMregsGw0uSb6ncuAKosTgIE
	 w+sgh/ql24KHRhUXryBaSdQSw+U6TC7loijjaVOf5MkvoVgtnUQJtxtlR+z6+psi1SfTQ
	 fx9jbPf4Rg+IBccXT7JGkBSOSkqnaBMlN/MeVf8vqQclOfFrGAVbltcUvOyaFvH3CwNIm
	 ZGFOYvtefZxjStiUwq2xQ6e19ojbO0RZGj6HO0iO9aiHd5C5WG3IJaDMJsxar1+dkIv2B
	 XxTnR6NRjlVZiCOnsuDJcpWVMtBswyf7lFhUbLj7cOmyor0sWYnMUnZ20+qmd7B/RWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7vZVFCR;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB01B606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB01B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7vZVFCR
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b00804c30aso22071981fa.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631209; x=1797236009; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
        b=q7vZVFCRjPDkMDMUEMEB38mePgG+YIvDTX4jysQ+YByryrg3crt+EHvJJtbmpz4FVf
         hkQ9rROQebjmAf94JsfQY2l1EAdNh8B4UagxchXElb/HY8r/dH6nhiDFr6d3B6/1o0QE
         OTIEIiqFP8vHprTH88SVzDaA+K9T/yKPM7SQ+C2EEQdgLgvJ64lyfmanez2J9XfdstKq
         aHtrJSlk3c5S8Pyh82G1ORoRU0Eg5JqTG1NHqJuI8RZ25hHPVjpTIGK0nctXM04IodCD
         EX4XmtYJa84XAP3INX2FL89jdd/mj645f+CMflEbWyQb12NAddjJ41SDCru30kZbTF6h
         IhJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631209; x=1797236009;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhZq0S6egwD+LhCE61/jndmVBrrstC57hV4/ZWeusQI=;
        b=J66h1NPdwVz9FiawQY4qVUxEy5vuVZzZrf6SkBUlRd8mYsRAWFxWJTmWZ6Nu5hnO/P
         FlI2qHLeN6Rv99ud2gqgAZuP6QT1canoBoVcfUzRmc1zILTkfM12NraNpUTwInqjig3z
         DyMUkPkE9SDS/Dlv8+ZUVbjuoP5hcbcn+O6xncRIdML+OW9NL/zviZp8wtl2ymLmh4qJ
         G8mmnRRtegE+yZYlc+Q5AdBGQw2j0ALeqpJQ1tnPk+DKr/qV25KeyqJmCJFOvcybAODg
         VEGlOF+rfSbjOIRyerO5xACO7H2Y31p+ljdiVbEP8GetRnpdm7pkLdhEIrn+WPcJkdD3
         ln0w==
X-Forwarded-Encrypted: i=1; AL+hErFl+wExwFZFCMItOstVvchFw7VjiWBo/bXEdp2hEJvpiN6lqixr+Wr+1W0an2V6vRP6+fLmk1aKLjm6@vger.kernel.org
X-Gm-Message-State: AB4q+uFnUP+hphRmS3+ejcqdfHsyGzle8RhlUFeKx2jCDfXtIBc0yip6
	mKrQng4c4sdu+fk5Ux+aI21jRtcbqXxOMeNIdap6xMU56GaYZHjkGb8X
X-Gm-Gg: AZFdTZdCtO15kz5X++MPX/eSjq2OdcXRPtQNPw+x1lNuDzjhryg8F4ULM8ivl0o3L5I
	h8IvbFag57WAkP4nDvn7yrZo9X5jgB3q4sqEVdLXPm8covQ8wZFT73Jjb93OjXmqFKUmMzp9mvA
	lN4E6zoE9E+7APqq9O7uXxIp7jMpAFqLa846H7FmB0ec7NlGPGIPH7RzA3sxVhDeu8MSxZhC4SC
	qWzq2tq7YOjA1dTHSYab2nPdnVTMPx0zF8KU0QrtRbqdFiIEx1nxn/Y5dAl48R4COHv8tO4UMPx
	OTYyhU+JcMOgfyB2IjzupO1lOERRT8ZZTUXaGD7T+2aa2PT80kFxjCJomDaq8FA/AFAkBdr3tTZ
	Q2QqY4Orj+Dl2U0ihY1iAyq7WeIZPzQX4zzBRsl513HBhvAAra6ktxFbaUblQtHmqMxEGFjIV7p
	9i10lo94l2xV505V4rpsegS54s03WL2t2Jnr5CvTGNzGh0Ge3ATm2ZM+lPy1a+k8s3phhO7GBMJ
	fgiIUUG+5sA3t8zHvAQD6qUTWlAEdM5VCbJIEjqyuSykRKr7FFgNQ4SJJ2rWMF8DU5ZcJ28ED//
	W+6So15EYCrxNtDPEmOaeZy7H8BxkFqkn5hPZA1wJZNxKwgb/WTWyYXH
X-Received: by 2002:a05:651c:3136:b0:3af:fb7a:36e7 with SMTP id 38308e7fff4ca-3affb7a4ab9mr31791301fa.22.1796631208608;
        Mon, 07 Dec 2026 00:13:28 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm35489051fa.12.2026.12.07.00.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:13:28 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Markus Elfring <Markus.Elfring@web.de>, Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
Subject:
 Re: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller support
In-Reply-To: <sashiko-outbox-252494@kernel.org>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
 <sashiko-outbox-252494@kernel.org>
Date: Mon, 07 Dec 2026 11:12:59 +0300
Message-ID: <179663117925.7.3907349401379000360@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks. v10 drops the standalone data patterns. The NAND core
change in patch 1 retains the controller's monolithic raw
page operations with ECC_NONE. In the actual NAND parser, the
first parameter-page read and subsequent Change Read Column
operations pass, and split data transfers are rejected before I/O.

I verified raw reads, writes, erase and OOB with ECC_NONE and software
Hamming on Almond+. Each run restored the original bytes and OOB
of its scratch eraseblock. The device node reference is now
initialized where it is acquired, as Markus suggested.

v10 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com/

