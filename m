Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897128;
	b=vOZ1VLSue+eV93zXHT4a6iSNmBYGegqhiO6ymPZiHSG8woK2XH0yUJ5XfH9JVOt0UOFY
	 0UbzKM1U8qSM9DQXwsO4+cxt2bryeHjkMvmFXDT/ASH3+icbRKfJmJGXqUvYhqgIVfz3E
	 k1iTEjFTo1jHnYHzxsnvH91jmbdH00QExS3obWywVnUqMwLSOS/uUTiBIJXWK4VYbc3V6
	 sEsRWn08RkHNoX9N6WM11C2AiV2jF5Q2Uhz8LJrpBkY8I9jDnITc+9hhcw075NcIq8syA
	 Erq1Vh5+bGkjHLzAzzoyR9jwLr9U/xJt4cSP1mNYtisNi4KnjbOLj+hxDrDxQF+GKdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
	b=g8EAKxmNuyzeF6vlhzk0QRzPM8qv+xps+20buP/7WRGjlXe7V6kXuOmVNdacY6u6Mdsl
	 mrLORUU6j+NUyXr+WfuXnx8CyxFF5xQT0jZPpM8oykbkm7DFI8YDZu4bB2j4ZNR05Z1cM
	 BmRJCa1bjs6u15vxFZSakfgPY3PgENl90/SgLl5EWmDn6IxZJFxD8n7HOIl0/zuGSIPz+
	 QnWSygSdz9/j7WJBbw+otDVNgsW7EfPfmgU4YPXLaPw7g6H1Us1Bv3jyiLSjzZsLFsV6q
	 75K/W2vqEfyxszCEpW/oNONe3+w0Un9tIG8EksBf/6zts9CSIKNsxag419rN+i6ZkDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpaeKxp2;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19563606A321
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 20:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19563606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpaeKxp2
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86103aaac12so5381718a34.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 12:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897127; x=1796501927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=tpaeKxp2Td/R4X46Xxjm/u8DZFEp5puqH3lbxHDOd8bUv3iSRWcegXzG8975YzrYp4
         Bea4ErEcP94/D/eC8hppjpipj5Yyrn0ta/k9k1PGnHqt+FPkNk7DSU/QxSKovtulhQGz
         UOto/ou8p99eGsJDir/f193XXXbon8NCvEWZxS3+zmei7aZk32VbpVSVYy7vgvgUrFFu
         0Hb1FZhroqPSTW21qPprPgL39N24tM31XPAK03eNBi1C+75fsd06NomJRZwkohenRJHJ
         Vdd/6a/LIDDjAUgzTi1FiBtQFab8iSGgoqZYvLYPjPTuJYx1JibgwMoPc5pphHSeLYwr
         RXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897127; x=1796501927;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=J4j3B0MllRsk9oyGLS3zKDC30Ap7SdWoGCm46yiZHVsxsvPz5OPRdSpP7D/Y+gZBBV
         YPu75XmwNqd+2IsPxY8oFdqC4f9TjaqwVGHv9Jz9yRr7uiGcWx3e45s5JsoICgNx9z3X
         PgIk4YvjFVLSQVj680OhfNgPPmyWtBxeT3Osb7enoKMutL7ORQSIpjBBCy6xWXpWq2HL
         sgTDqjBhndKQsBwIA9qZaH5tFpOqAUsDcUNcb1bW5hz8/Re93/7YZr8OmJzNAx8CaP58
         jvqB4MFHvh5Dj0uoUSRqcMUZT0XNXkiGcI5Me9Ks84kyEh5ByKSs2vEJL5xZkl+qpxmX
         Nnew==
X-Forwarded-Encrypted: i=1; AL+hErGdwqNCb0/9fUiUQMj8UQzLbDLvayCky/VlD7ye0B/feYOFhrYhRh1AWeQIgCl+hBJgz/X9A4UU+xgN@vger.kernel.org
X-Gm-Message-State: APuU4Z+p+O4D3b/VlNDmVZS0d+z08vcfkt+nthSNk3YDlgiSXBZqgn51
	Up+CDWZXAMsBkX58Mc/9aJci3XGiEBMIP3ChcLiz8fZmu957weduvc6h
X-Gm-Gg: AZFdTZfP6DGNz/re3T/v8EPY0al2BCEHWSyYR84dqN3U2juHE/pUqSAMD8Vws+Htg5W
	opg5xKieL5kTss7zKddLBJ7xcBwlL5tYySk+8sR1fM9fwMYiLlyBllt/PPpIYn2C43G7BKHM0HM
	y6zOYtaRsxnSM8TNz9c/uZLL0ftWUW8rXTtsouFkuIPpiO3xpjbDgeXs+/dU84BJJWTyYSPkXt0
	4uDeSoQIT/RGPzq1QH17AUB6f/qxY/Rbeus9OjYRwJz6VQBr37+z8dhu8tUbKYYsxmA90k734Fh
	wECcYFqfTuoUkAguEgnCzpYGU2zZO7ca3VoR17sDuwFpbsbeOLlVcHv3pvE5JnnkGj5Hkg6JfDu
	81ZjDoCv0cVDxDs8GuTRWf9I4zFz8IBd4FBFJ+GYqrMFEya7QWzJd1KzbNGxQu6pyjeAoj5jum7
	xx6LAphEh6HkJYVnlWR++99TbG90vOOjPmko5CGNaCR2DadTaF/DDpsM9J+/P/piTOtYQ2JJmqs
	/NP9fib/+p+q1zfXTlcGooVKxyXuzVJx8SBwpUdvYWvQXDKti8bk0A36s+KREVC4nSnyYlbJUAi
	Xk8KmSuCRfek72jXAnieupLcY/6mqrSM8CMSdsSfefjp7TTgdC3TnVZYuKXRrq+dDq8QQvqsxaC
	6miOltczy38/2EJSFI1TdxW0lm0U=
X-Received: by 2002:a05:6830:2587:b0:863:3a1a:91db with SMTP id 46e09a7af769-8633a1a9fffmr15373346a34.11.1795897127059;
        Sat, 28 Nov 2026 12:18:47 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631670c44dsm19465810a34.0.2026.11.28.12.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:46 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Norman Herms <dockseed@proton.me>,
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
	Cristian Filipescu <filipescu.cristian@gmail.com>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Sat, 28 Nov 2026 15:18:44 -0500
Message-ID: <20261128-a733-dt-v6-07-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <0a7f4a31-81ac-44ee-8cd2-7b5526af7442@arm.com> <IUp5Ow8SUNdgtour7we7BN_rry0fuoBNw-ucfXERukfbwTWvoWo5QjYLXAzxftTjGnsuhCCnwvxZ5fBpL6pFPL62oTr2hZddgE6XmrQ76o0=@proton.me> <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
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

> Regardless I wouldn't want to leave it completely unbound, but
> instead provide some limits. I guess for VDD2L, potentially the same
> as VDD2H, it should be 0.87V - 1.12V, which seem to be limits Google
> turns up for those LPDDR5 specified values.

v7 gives the A7S ELDO1 (VDD2L) a range of 0.87 V - 1.12 V.

Per Norman [1], Radxa's boot0 sets DCDC7 (VDD2H) to 1.12 V, above the
1.10 V maximum v6 has for vcc-dram. v7 raises that maximum to 1.12 V.
With either loader neither rail is then moved after training: on our
chain DCDC7 is 1.08 V and ELDO1 reads 1.075 V, with Radxa's boot0
DCDC7 is 1.12 V and ELDO1 reads 1.10 V.

v7 also drops no-1-8-v from the A7S &mmc0, as you suggested on 5/5 [2].

> I will adjust the DT for the A7A.

The A7A board file travels in this series as 5/5. Should I make the
change there for v7, or would you rather send the updated file?

[1]
https://lore.kernel.org/r/AzjLG4iAqXVYU5xs3jzLGCHNElMjyalfu_xCbgGLeyvgkAXIXMDFHCm4LUyEe1sq6C4gcLhjyje0myr_eNKHhYEmWpoAVHJF0YHgGW7cDVA=@proton.me
[2]
https://lore.kernel.org/r/5cde8317-61c0-4405-915f-44fcc3c54389@arm.com

Enzo
