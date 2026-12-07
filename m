Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650125;
	b=icTwKWywdvchOOeN/xWvH5uPdImUKtC+gGjE7axmxMS5+ux40xDcGGf8Z8Kjj8qIU65O
	 SeN1DJ0sq/KGG10j4lCqC347QHk84hpdZVMo0mnXweYVtt3WocUkCOIltnM7ydm5fpvjo
	 ToLi9MYaOYCnMDtnfDBIa32ssyAgY2MK5pnAUBuohzmWwX027eeHiMFa7X6OJX1vG46gY
	 XWK5BpadnpmyvaCJ1yVsguXja1+FWukizk6XYValxf0MPwrefgYyV+MTqvK0+Sgk9w11X
	 tyyIhfqYGrBAMfOewXblhzkh80NQVDoqmxJaqLm2EBDrNQ0gbGUQlArYJ1vi9v7aPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=6/scdyKtCGBYbd/ne8NCVR4OZVe1XzViRVvnSVfo7hg=;
	b=UEWfyejWyHkQf034ZoJcnr0VprBFzQfWFahveHq5Cdym1RQ2FCEvDHnzYCyVYbx8kGru
	 IkTI16xg8dhe+UEklHtEQJUqYXnwzkfFmV0rKcVwygI41VPkBA1qLuRGgUzIGhzLLRc8s
	 wdfSoc0jeyNnAy3Fcm6+y2eTeaLxQoxHaBKbEdooSNMXra4nMIkfhOCQwDB0BlxIJQ+Gb
	 fPKHv7vyhJdNKqe8bMmmu51V0fnM8Ay7qwdwlYQL9CmDy14zNbptHbgnfFt+4BNcfWyFQ
	 3xWlG0czVfZui+WofIQHK3IDwWJk/5Ien8HpDDpNkZcKKsKV3DVSvM1eCEi4LqTiR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NQJsKN9Q;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A308606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A308606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NQJsKN9Q
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so24480805e9.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796650124; x=1797254924; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6/scdyKtCGBYbd/ne8NCVR4OZVe1XzViRVvnSVfo7hg=;
        b=NQJsKN9QOKjFq0+Rv5pfomDJ5J07JmkMU6llT0A0xE82obGh6wWFd7GyjEQVWkM2n4
         KWC8bTusqoRtV+0ZWe/LZBfbSA0PuO89WA9TD73KGSZ74F0KpCTM+NtMSNDSL17l9grG
         ydAQOdxsRKt3/nL3d/sywVYlFc9gu+iwzGA6Ihx8hb3CbXMbmUEM9YenQsE20FStmLXY
         sT8HEZ12Y216KIrk+4+vmdfP+eqaRp5pYcPXmbWzsP39PPvXZ3fJd8jGOzOZbE/cNtWv
         gY9gQEWiJ9nwxyxp4XQlz6ehYxAfSX6ZJaRU4Ln374MYYx98eXIXJUS6uZ+NeYFCFJOe
         v9Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650124; x=1797254924;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/scdyKtCGBYbd/ne8NCVR4OZVe1XzViRVvnSVfo7hg=;
        b=Y5HPx+ae9QW8GuFO8a3GfvSd2gQBp6dQ6BX5cmW0DRGwzsN8SX3XDFwFP5rF90xH3/
         pq/z88tItAZiVFdGshdydT2pw7ad1P8Z2MmLQVXlLFbtF6fpFX/kaaa90fyVK//IRgcC
         rvggLawLCDdvHllnGydx922Yq+5yKKlJ4D4wJEbuvlXGbCmpOOnmUzhB7Cat0SQtUtqH
         wyW4ayCXUj+3B+qONFISNw7mMPsCyJz1d4ZgjAju1pycqnPz1yCE8Vl/8rV8lMLqF4Rn
         FRWCAqDubmYCEHXzAKqmxHLlnml5r0ggZtr6WOS6Wpm4M85qMvC1qTUVJZ/MtxYL9J1M
         BFow==
X-Forwarded-Encrypted: i=1; AL+hErFuOQR4nDFliv7hYaVyjj3MqaJpgMIq61vBCY0U+5bCmqBeKLpLzNkEHJ4qgx5N9bCOlB0FbVzax71u@vger.kernel.org
X-Gm-Message-State: APuU4Z+z9RSTck+4FTDD8lNfQaYN2cMCEXtJYbH0+WjtmFRkmmoFz+A4
	Ztb5W5+FyCrfLuejEpd7CR8pQyJJ0pFRLEa77bL2l2DodUY0ksaIz7C/jWpzXtaHDg==
X-Gm-Gg: AZFdTZeuXLeYmwOJyPQkE0OWxqhZD60XxkbJ74/Z2ZLDb+GnliC0WiVwqbr/RIT2Hae
	20qgZQX2Ytftil7+y761mEfcl05lWB2VanoT6wWaU6dsDUP9lgLSFUrLR9yszc7E9JhXFk0t6+a
	DoJ30xsqKsGiXak+YUefdwPBN4+otH05qiIx1DgrWCoYaZ9IK1ZvLGmWf1IbZATOkyntFJ7Oi3C
	lB72HXW20zouVgEqvoT+FDKOEYSBbf33OrlHs/RS2eDUfPyKxbxIBhtD+8nmpWlmz3NhEeLBijI
	udhdSv6ayBW0mTmg+RVuqS5lHmKZ/DRNtGQw7Q0CdCjcxsbZva9MiilJlVLa7IwX8b0FVKA6ZSX
	Zl94jHEOywldvkXiyPFOVXckDTQSCVF6UXTWkCEcDcXtaU7uJpfoZWKk014dNxnAbd3F+lzxxww
	9BWsAObO7Yb8IFcB5/5Rnj2fSGNPZygAeBge4N8AqJSfUrdquyXw9Ft/3bURDk8wI05W5NnzCCb
	JNt/6RKc3zjeTh8oP7WeKIV5OjGIJ3SWQbu4qgB4SAyXJviusJjQ/JVtCU7Hxq3bKN/ffxoL484
	Iw2WDsXoy0AFfM5NqAWsNojzM03/6RF0w+g=
X-Received: by 2002:a05:600c:8b46:b0:4a1:f377:5c6c with SMTP id 5b1f17b1804b1-4bbeb8bd7cfmr207419485e9.10.1796650123551;
        Mon, 07 Dec 2026 05:28:43 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm381913365e9.12.2026.12.07.05.28.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:28:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 14:28:41 +0100
Message-Id: <DNEJBBJAD3BQ.36602C0D95YF9@9elements.com>
Subject: Re: [PATCH net-next 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, "Georg Hackel"
 <georg.hackel@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
 <d5596001-c5b5-4862-b42a-4e5abd3d8a02@lunn.ch>
In-Reply-To: <d5596001-c5b5-4862-b42a-4e5abd3d8a02@lunn.ch>

On Sun Dec 6, 2026 at 4:26 AM CET, Andrew Lunn wrote:
>> +	/* For phylink ops */
>> +	struct mutex cfg_lock;
>
> phylink does its own locking. What is this actually protecting.
>

Thte MAC configuration itself. umac_set_rx_mode and tx timeout worker
run outside of phylink's lock and touch the same registers. So for eg.
when changing PROMISC with r/w on UMAC_CONFIG_STATUS, if link goes=20
down, TXEN/RXEN are cleared between these r/w's, which would re-enable
TXEN/RXEN (without cfg_lock I mean).

>> +static int umac_alloc_rings(struct net_device *ndev)
>> +{
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	struct platform_device *pdev =3D umac->pdev;
>> +	int err;
>> +
>> +	err =3D dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
>> +	if (err) {
>> +		dev_warn(&pdev->dev, "No suitable DMA available\n");
>
> Is this a warning, or is it a fatal error? dev_err()?
>

Should be a fatal error indeed.

>> +static void umac_drop_tx(struct umac_priv *umac)
>> +{
>> +	int ret;
>> +
>> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
>> +
>> +	/*
>> +	 * Disabling MAC when a transfer is in progress can leave it in a
>> +	 * state where the first frame after re-enabling is lost. Thus reset
>> +	 * here.
>> +	 */
>> +	mutex_lock(&umac->reset_lock);
>> +	ret =3D reset_control_assert(umac->rst);
>> +	if (!ret) {
>> +		usleep_range(10000, 20000);
>> +		ret =3D reset_control_deassert(umac->rst);
>> +	}
>> +	mutex_unlock(&umac->reset_lock);
>> +
>> +	if (ret)
>> +		netdev_err(umac->ndev, "MAC reset failed: %d\n", ret);
>> +
>> +	umac_free_tx_skbs(umac);
>
>
> If you cannot get the device out of reset, isn't it dead? Not
> returning an error here seems odd.
>

RIght.

>> +static int umac_init_hw(struct net_device *ndev)
>> +{
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	unsigned long flags;
>> +	unsigned int value;
>> +
>> +	umac_channel_disable(umac);
>> +	if (umac_wait_idle(umac, UMAC_STS2_IDLE_MASK)) {
>> +		netdev_warn(ndev, "MAC failed to stop\n");
>> +		return -EBUSY;
>> +	}
>
> umac_wait_idle() returns ETIMEDOUT. You should not replace one error
> with another, it makes it harder to work backwards to the source.
>

Alright.

> Also, if you cannot stop the make, is that a fatal error?
> netdev_err()?
>
> Please check all your warnings and see if they should actually be
> errors.
>

Will do.=20

>> +static void umac_mac_link_up(struct phylink_config *config,
>> +			     struct phy_device *phy, unsigned int mode,
>> +			     phy_interface_t interface, int speed, int duplex,
>> +			     bool tx_pause, bool rx_pause)
>> +{
>> +	struct net_device *ndev =3D to_net_dev(config->dev);
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	int err;
>> +
>> +	mutex_lock(&umac->cfg_lock);
>> +	umac->speed =3D speed;
>> +	umac->duplex =3D duplex;
>> +	umac->link =3D true;
>
> Does the MAC support flow control. rx_pause and tx_pause are ignored
> here.

No (as far as I know).=20

>
> 	Andrew

Best,
Michal
