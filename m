Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419793;
	b=yUv9gjHWgrCVf0+W7FbmmRX1+ocLPRQkt6/K3lgAeHtGhCIkW8rGth6HC4GVmsNZQWjg
	 suH+Ox4xvmZK/NGUiFI2heL4lQdViHaopGJB3jAOoVEKJzz6bbvLxD2WtmCsf2NPSLxJ9
	 3zl4pXD3j5ppfEz0+Tbg0An2U1pXeex5F7GcyBHHKiF4AYDv0OcgcV87aJSstjzp2uW6u
	 LaFHiPufYbbNgfQWcys0HFQRZh++eMsv1r7Gqeh5y6xayNpmrfRajHzi944KvFUl74dTA
	 dvXaogSvY5oNon/cHQ/Hp6dNWat5cd42mmxQZBj8z2IQXw59bpnTA4/6r61yLuDg6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419793;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=b/m+AAGtUdKJK01b1Jb0L+l9l7InoJUUpDOYftt/mAs=;
	b=Uluym5MNtJ60Md7qlpBj3GESijpwaLvZmXXadJTlg/qT0sCQxCL2kEyBgAWhquFkiSOS
	 55yMX4BjkN+0HWlGOH9zWkFV09hPCw1uaIhV4BIjRpiX9CzT4rSPZaBz9uLYUzsnahhFS
	 XEv0e6vgAB5Gy2wJzhIuqWTkt1EinFlmQqag1cIWYKiFfbvsYzaoR+MGEVV+KV1nfAc1+
	 UtQaqtmlz045KIZASOoyvsH2rWqWfDSP6x/mXkkzGtKhK7LpRx5ZKu5mvlcRWc1jCBSmM
	 8goQbg2tgFHxqr/AzCO/FVLgitxgQUBGI046VDp5QEvZOFOKRjilANOPRiAYdhgREcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NIIOxUDX;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B3F606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NIIOxUDX
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 535D51A1ADD;
	Wed, 16 Dec 2026 11:16:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1691D60887;
	Wed, 16 Dec 2026 11:16:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7A534103C1F16;
	Wed, 16 Dec 2026 12:16:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797419785; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b/m+AAGtUdKJK01b1Jb0L+l9l7InoJUUpDOYftt/mAs=;
	b=NIIOxUDXY7j6/pPwZ+EnXBSKkJEDwLkm0WSbQjE1eJbWGJOuxcPs38eW30iWV/sAv+0dQP
	EMFdMg7aGALV6r1kqArUQja0iN2ToNmiIxUkwKvCZ7WMOgTUtLBk2Cqu9bpyRYMN0nNuoh
	YxCdPxwEw9hQe/oS+/cL6Ok1qBn4+JFYsut00G5/+PrSRzan2z8PQNdhV5/1Q5TaKi47tb
	0yQWaWP3Nz4TsKZe4/TfEcIgTzZDORd8alHApCur+vMGFMW5PqPrjAbqAQq+EHNOXRahXN
	S1/FfIxgjBZkT+r0lPwHHFxx7kU+lz0/BgUNB66f0NYynC/m5YJIfb5cWx0NdQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski
 <krzk+dt@kernel.org>,  Conor Dooley <conor+dt@kernel.org>,  Philipp Zabel
 <p.zabel@pengutronix.de>,  filipp.dunsky@gmail.com,
  linux-mtd@lists.infradead.org,  Markus Elfring <Markus.Elfring@web.de>,
  devicetree@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
In-Reply-To: <20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com> (Fil
	Dunsky via's message of "Sat, 12 Dec 2026 09:34:34 +0300")
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
	<20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 12:16:20 +0100
Message-ID: <87y09pcw6z.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

> Select parallel x8 NAND before identification and set the page mode
> once the NAND core supplies the geometry. Restore the original mode
> when the controller is released. Check both the data and ECC bytes
> for an erased step when the hardware reports an uncorrectable error.
>
> Codex assisted with the PIO, selector and ECC changes and their tests.
>
> Link: https://lore.kernel.org/all/sashiko-outbox-256632@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-258556@kernel.org/
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

This driver looks much better now. There is still a pending comment from
Sashiko on the binding and on the driver, and then I'll do one more
review, but looks good overall.

Thanks,
Miqu=C3=A8l
