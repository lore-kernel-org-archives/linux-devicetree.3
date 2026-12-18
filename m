Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580648;
	b=szMKNJwiFmbj2JRXLCw0eCgGyYPpSr3x/PYH818GAZemRnUUqC6+GiGBFt7sl9V1m86G
	 RIQdyShcL07UL4EaWbI4DTOO5gl5pF1vh+VeGLuoVDpFCW8/J110DBB9g9N0m/fcGIoIP
	 NcwVbC2yOCOlfGGFcB1EPnMmPenrRUhbPG0ehJCKwxB+kP1QZCKgOtx8RROzKUXPNl17A
	 jKOIkBpgI5TPnT7HGNXqaTenLCjIlMhEtQyKCm8iYtja4YaSEwrCgJlUFrdt+ywrOc9fu
	 PkAgI3laol+BLE8dXGprd8fKqUM6axU8gzYE20eGRsBCNGgYUyeF8V24XTanJQjYS+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580648;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=uvDRd15w4HyskfrpKsgNg+c3jXxjQ8ek/7P5n0uf3FQ=;
	b=CKSYs5ipBdEXgRrgGueL5XhnithxRZR/nwa6M639xd88NFagiozs09e8il3EaO0qHK6t
	 mmqGhTceGMzRNL6fZDlxfkKSQrDSBKJoAdgnAHIbuo/YgXkHlAWcEQVhlKyrSb7LrN871
	 IUo90Zoe/pJXZLxZskeA6BphdFE3nzjesZ2L3rWi0SBmZ1FHPZ4mnldnJCDKu/JPKYLF+
	 6NXqR+knf4sbVADDQc6mliPLRnTJ1OYv+pkc+JhXpEutRMXVHsazd/1ZwINghJpNnAo9r
	 0feUFLL0DIvV5bHj5eVk4UQuk8cRia5gXBoMdsuqGeax+dpm2hnD6NYmtPBW9Djp6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CSQIr8Lb;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C202606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C202606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CSQIr8Lb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580644; x=1797839844;
	bh=uvDRd15w4HyskfrpKsgNg+c3jXxjQ8ek/7P5n0uf3FQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CSQIr8LbW2eK8Diji6LOSWE3T8ACdLzftMp3omRN/e1hWI5y3mXoHAlX+mO+vpEgo
	 PBu/jZQXJNN/X40MrNUaNxiVp4denc+jkC2aQf7GBuvxSwGvagItiuspLHuFxoidFj
	 hEqJ/Mn4eDBOMP5w8r/sSsBGFlOQaC9qhEWBT8VqnE443x0qem6jy/g916cPOhNaur
	 hVp1zhByBqzqhiMwH0y3ZvvzzSYqF9v/9KGqwiBvZa/+h91OyQTBz6tJ4tjypyC1YG
	 LLr1PEPZ3Wv/K7i0hqzX18ac0AKGUIDc1XmmdnAgq5bFZzAnFBUm5CWHIZCQTlcA3+
	 GGTavehN04Jzw==
Date: Fri, 18 Dec 2026 07:57:21 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: arm: mediatek: add Motorola Moto Pad 2026 (sycamore)
Message-ID: <I75kzwZMzVfSOzfp5XzKSqP-9s4mPMzqODl_KWrGAw-bv3zpdZziUF7vr6uM_e7c-37Itk3jfY0e7n2-wZORavpaXYQnAQKoxog70xy3tnc=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 4e83802816455881ed69186bff2dbf23fdd84609
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add devicetree binding for the Motorola Moto Pad 2026 (XT2575),
> a MediaTek MT6835 tablet manufactured by Lenovo under the codename
> "sycamore".
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
