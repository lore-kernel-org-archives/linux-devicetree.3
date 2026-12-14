Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236883;
	b=r0txyxFytDi/HNsWevhVqF2XwdGbQxxIlSgyZr4LEiEt3201aicGL4ATnmh/PlWNIYhd
	 ARV2jWfduHcVeahJs3VwjWtWxlgYrhuokIUv8DbqifKdALu0NkFlk+ykg1ABiLyTAHsFh
	 GP2q89AwAMaTIglQ0pCm9kjSBdDxeV9Wdl5acUUJesf+FcRRHjLR1i+HgTe++3kPT/wEe
	 YGdjessmcu4N1aMhGHASJiYbtYecznyYqV9jq7obuVsWNJCJzCy9x/gF92sZ4swxWzaH1
	 XtFxRUZi1GPaT/OMyvEJYiGnsKk0hUmouE7pYvG77bnMCgLWPu81bawN2zPN2cory1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236883;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nzV/kh1IgKgkrpni8iKsC4RvzZaCIBCs/p0xOV6Ni5k=;
	b=e3DHwiC5oMtvvsrQac1cZQBN18rIpeT7L2J/52pBK9jLMX10fVihzTLWOlNDNzPyzVFT
	 bb/4O6kpG2OZAciVtjkXiILiZRDorHk49OuNyK5hQ5C5YiHVJMrWkughtNI661e6TCSB8
	 cQe+edBEKapNPpG94UTm2d7UZ3eLwpk+mKnn+gVjq+GLcHWWSi1eIoTqJw5ADSZMGvl27
	 j9JPETh3UPtzqZX0AeGxCosb43Wg2OiCmEuZs7HXEEDj/oEQy9MvPRFWoT/rBBNMVE95F
	 1JNo4BI66tQKhThzN79W2ImBdW50CS0qbJF8ITFKRYJoQv4hPOrQA748Z9fw5Sxq+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=swNXp41m;
	arc=none smtp.remote-ip=91.218.175.215
Received: from mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5150B606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5150B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=swNXp41m
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oS8hf9DMMWAIlpy/i5hsAXWrPpbk8CAPDxBEXbRLFKE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236881; v=1; x=1797841681;
 b=swNXp41mPEKzfTEkSDeIArlfMPYTWFV0P2BNt5SZy2UnZc9/Us//fO/v0IHsAE5uSD8yAxkp
 l4gDNjjKdAp6idC+uZbqxeq3hZGvc5oblUHvmstQWZILVVZ+K8n/54wCJcJRHlSvBuPFVsE3X47
 lcOKnwO7TElz6j0tgDajaNhg=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce9481106faeeb11;
	Mon, 14 Dec 2026 08:28:01 +0000
X-Mizu-Trace-ID: ce9481106faeeb11
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] iio: accel: add a driver for the Bosch BMA530 and
 BMA580
From: Siratul Islam <siratul.islam@linux.dev>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Haipeng Lin <jimmie.lin@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179723614277.1816.13837966147431726003.b4-review@b4>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
 <179723614277.1816.13837966147431726003.b4-review@b4>
Date: Mon, 14 Dec 2026 14:27:55 +0600
Message-Id: <179723687568.15002.9963691466804287467.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797236877; l=1085;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=oS8hf9DMMWAIlpy/i5hsAXWrPpbk8CAPDxBEXbRLFKE=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QJV++5gc1BUmGQThPqAXqmWsEaS8N4RzYyYBdTu4OUDIEPab0cz7LmC2qg+FctRrgdjfVKDbc6F
 xLpgALZvzggU=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On 2026-12-14 14:15:42+06:00, Siratul Islam wrote:
> > Add a basic I2C driver for the BMA5 family of accelerometers with raw
> > acceleration and temperature read on demand with selectable range and
> > output data rate in continuous mode, and a mount matrix.
> > 
> > Feature engine and FIFO are not implemented and left unused.
> > 
> > Add MAINTAINERS entry for the driver and dt binding.
> 
> Remove it from this commit
By it I meant the binding entry**
> 
> > Register layout based on datasheets.
> > +	switch (val) {
> > +	case BMA530_CHIP_ID_XT2575:
> > +	case BMA530_CHIP_ID:
> > +		indio_dev->name = "bma530";
> > +		break;
> > +	case BMA580_CHIP_ID:
> > +		indio_dev->name = "bma580";
> > +		break;
> > +	default:
> > +		return dev_err_probe(dev, -ENODEV,
> > +				     "unexpected chip ID 0x%02x\n", val);
> 
> Don't fail here. Since the register mapping is the same, we don't need
> to confirm which one it is. Just continue with a dev_info().
> Or you cant just use client->name.
Sorry for the typo. I meant you can just use client->name.
> 


