Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510746;
	b=GaMZKXEZ5YKE33N164m25mzMQH/QrswCrRHBohp2rBDVAVCJczbqNFDvDbI2fdRenBa5
	 R1lMb46bFC0kdwammiSddMCW3ZsNX1gskJrSphGI2iSKxOlNQf6+fFlKdLLCTJJbnntN9
	 IjoYPJuICsaru2wdmIx9PnumbooPdVgtWl13JH1jqDS/e/P2PD+HgyexP2KqAOjTsLw56
	 WghhfbNqE0zw+oeqISyavser4eXGyFC/ktD/uLcLN6zfyvX8rcN/rWLYMPa0ac9kNUylh
	 KlYgKs3QF9zJ7iIOfvWXhHTV5QTHHxPaVDtb5Ch7530560NE20NckLfgzy7Xhxpa10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510746;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=dXnH1COR2Okb5mWdVbQtZ3MhsLir/QNMRobjJccd4Js=;
	b=Csza1pLEUmxK5ovbR9DYioJ45MAaMDUhvn+KYWvwOZt9VrJb9iOrmU9TNd7t6BBQaLBt
	 j0P9VBebI5JiUGMuA8oCa3rLGw1wcVCeiKv68hIvqHtH9VG5LkVRl/+SAkxV+vexfHnxp
	 0t7gweybZkoc6afDbHGsAuYOlC43XQ5gsPotfy7d6TM0V4jij1hQif/zA+VoSpS1qZ1BA
	 tLv3Jn8Qo5X9ux6wivIcQGBqvJ5uFUS0zwPHbx3jqzd3fSTToepHvaadlIhCIKy9372Gz
	 hn0WZfpE1b73lFVv64ddQd0+JAV4uG3ButA1VLdCNa7ohD+H0CrwVUEkK1B7XAs+5cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="z/LSmeZh";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60E1606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60E1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z/LSmeZh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 134C3C072A3;
	Thu, 17 Dec 2026 12:32:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48A30604ED;
	Thu, 17 Dec 2026 12:32:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BB1E3103C111F;
	Thu, 17 Dec 2026 13:32:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797510742; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dXnH1COR2Okb5mWdVbQtZ3MhsLir/QNMRobjJccd4Js=;
	b=z/LSmeZhBCd5woGkks6yhss8NpfFtrtHNOrd4w79M6zTCJ9HmMiXCt90OeWP15JDjH8saO
	3FV6x6DffL/1cxnzI68T37Znld0GuNNNg+HUeUO2KCvoEOMC/hvkKK8Nwb7aUkfS2hQ+Xk
	mPaTKps0Cc/IHARt7tuHgsauC1TWsvZwaInB/7gsfeKuPxjmRhXZYmoFcfDuh97sabMI14
	dw7UbU7atHp9QwmQ3Ul/2b+0QEixUgTKawsrVxUGwgpLmFoenOokxjNTXrf2lrVPpci7tS
	KnbXXixkIRdzRW6L9QbM287MCz5Q6zAXFZ5pt/lqTc2twf2JEqSoUcYwge4yQg==
Date: Thu, 17 Dec 2026 13:32:17 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>, Liam
 Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav
 Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v1 3/4] ASoC: dt-bindings: audio-iio-aux: Add
 gain-ranges property
Message-ID: <20261217133217.7f541f70@bootlin.com>
In-Reply-To: <c11466e185d4588b745ae9f1829472d494144ebb.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
	<c11466e185d4588b745ae9f1829472d494144ebb.1797436020.git.chleroy@kernel.org>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 16 Dec 2026 17:06:09 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> IIO raw values alone do not describe the gain of the audio circuitry
> controlled by each channel.
> 
> Add an optional gain-ranges property describing a mapping shared by
> all channels, using signed raw values and gains in hundredths of a dB.
> 
> Document range ordering, initial values and the restriction on
> combining gain ranges with channel inversion. Add an example.
> 
> This is based on similar work done on simple-amplifier, see
> commit 04a1fe8e6582 ("ASoC: dt-bindings: Add support for the GPIOs
> driven amplifier") and commit d25e00ecd5c5 ("ASoC: simple-amplifier:
> gpio-audio-amp: Add support for gain-ranges")
> 
> Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> ---
>  .../bindings/sound/audio-iio-aux.yaml         | 35 +++++++++++++++++++
>  1 file changed, 35 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml b/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
> index d3cc1ea4a175..91e645056592 100644
> --- a/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
> +++ b/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
> @@ -46,6 +46,34 @@ properties:
>                 minimum (resp maximum) sound control value correspond to the
>                 minimum (resp maximum) IIO channel raw value.
>  
> +  gain-ranges:
> +    $ref: /schemas/types.yaml#/definitions/int32-matrix
> +    description: |
> +      Gain mapping shared by all IIO channels. Each range contains the first

gain_ranges should be set per IIO channels and not shared by all IIO channels.

Each channel is independant of the others and the hardware design involved for
in the conversion from IIO raw values to dB are specific to each channel.

> +      and last points as pairs of signed IIO raw values and gains in 0.01 dB.
> +      The gain varies linearly in dB between the endpoints, with one control
> +      value per raw value. Endpoints may be given in either order; ranges are
> +      exposed in increasing gain order.
> +
> +      Ranges may be contiguous or have holes between them. The first and last
> +      points of a range may be identical, in which case the range contains a
> +      single point.
> +
> +      Gain ranges must not overlap. The endpoints must be within every
> +      channel's raw limits. When reading a raw value covered by multiple
> +      ranges, the first range in increasing gain order is used.
> +      The first raw value in this property is used as the initial value for
> +      each channel. When this property is present, snd-control-invert-range
> +      must not enable inversion on any channel, since the gain mapping
> +      already specifies the direction.
> +    minItems: 1
> +    items:
> +      items:
> +        - description: IIO raw value of the first point
> +        - description: Gain in 0.01 dB of the first point
> +        - description: IIO raw value of the last point
> +        - description: Gain in 0.01 dB of the last point
> +
>  required:
>    - compatible
>    - io-channels
> @@ -62,3 +90,10 @@ examples:
>          /* Invert CH1 and CH2 */
>          snd-control-invert-range = <0 1 1 0>;
>      };
> +  - |
> +    iio-aux {
> +        compatible = "audio-iio-aux";
> +        io-channels = <&iio 0>, <&iio 1>;
> +        io-channel-names = "CH0", "CH1";
> +        gain-ranges = <0 (-600) 3 0>, <7 600 4 300>;
> +    };

Best regards,
Hervé
