Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253714;
	b=X/iScFD9ebTvfROSjvA8IK8kkQFk1NVzOxtz9f/OnoemBoKl6MGGL6UieNf9J6Pkk/Cp
	 o2ZtSOpLoFAUTCFPwIx1pA+PpAx5DmLoGeNUsq2VnaUsc0EcjIA1DWzFJaWZ84hlaTxbH
	 irGqd3xRpqtpJOTC0ufAXWxOOiy5avBkdCaTEbVfYMms6qx/xybq5uqoA4qI5UF9B2bxJ
	 POLeWARk+TR6041VIrWz+8rhAKsNW4G+W3KMhBL25PB66jeXAYpO7b5xm/QepOBPJmQvT
	 AbajdIlKOXBpTU4LfGRH3tbqy2wtG5+ydR0xmFc2zftJ8EnIOmLwDjLui7/jZiaRULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
	b=m9/VbadGsRgrTODlMhGzPuY2r76xf3s407RQCiU9wZ3CZAku28tJcKpkBFA4mk/hwa3y
	 Z2Yzo3DXawZkP3nBJJ5t9tHQWR4T9cC2hVmnfFlBih41713L64SC/OqlzHK5mScXe+7PW
	 AOglEfK0cVfsVk4/h9ix4012MnvPmrzi0MPwgrNg5AWOxOmMdkdFEPeVjV+IdK+lRo57Z
	 9DenUTY+0InkBP6ewNwnJEJ58AgR3XCQC4m2Hs0Hk0t8vVZrAvnDNkODwi5IkmQsaAh+J
	 am/NOJTzmCXg0daLMQM9RGtOzQ9iVdfNd703s+uh9SjXYdSaLcGsl2pOUVlNc/08phA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APKhxTrY;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C8AC8606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APKhxTrY
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3632366c88.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253713; x=1798858513; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
        b=APKhxTrY0nEFNPenHxrJVrY1tZRagiz3nrprKX4SXYqJ1xe0M0phc+TH1m9pBbM/rt
         w9A4oMiE9Xu3Y3xuTyCoRVwkMjFGrMcph63S9NuAlIRIsia2DwfaJohs9KgKvv91H9xO
         8wClzSGsCGXqeSik5MA+sfdiubwndURfTbzEKWLygeMAsVLZwLziFMApoo9pgOzAcJGe
         5VmX6ZDFXr7dtpSsbelnK3oz4Wft/DBjdXvP3JTfKkbJEkHkRG3PLb35gCcbc0A+T9M+
         Kmjug5urQxGo5NUJQmgNbUqZ08gmx68HhaYsHrzk5SRoZuo58T9NF6LPxs5ucvdwsSo7
         iY5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253713; x=1798858513;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
        b=fpJyBzpXBnoLdKF2Nfbe/zBvuFPj/GESSZ72gGYb4JZZ2ELDGG/Hb3hJ+Nk9lmTMro
         t7nrXvWGePjs1B5Bbh1oXnsGugq1mQIw49iT/AJTxJjQRZxWdwnBuiqnuWypAlyKhifh
         nahDcaLNZ8DV3GIOokwYkTKgicwvZGz2XHOQHZFspWrrI/siseKXoMFXG4yRME+zsWOh
         1rO6GhwnruOpsgp6T29YCRjoHHNayuaiOzaMrkgmEzuZHvTh+a2/vyv5zQGrS6GBWCCD
         Ez3AT11GdxbqRnL+6XYj/gKmA+9gj9PS5Xwj32Uf198ozWVGfpibtz9rMVHmJ7wuAfxT
         g7ug==
X-Forwarded-Encrypted: i=1; AL+hErEeSdq8z6SubVkneD+QKWs7toEiSGY9aYhyJ3vR+dAvGzWHwhf8k1x8cvH6gN/ySjiLQez90z7OUL1+@vger.kernel.org
X-Gm-Message-State: AB4q+uGl61hJvH1WMJSoHWYnxKK9T7Nryos+FdS5k4Sqpy/k7lyNaZHL
	q+USNAQ2o0SfMuA8lXVcTJztP4IqDRvk0tGrtJ4QqwYlLUk0yjjTiNty
X-Gm-Gg: AZFdTZd0xUrCDiz/cpc31jdMjV4aEp7CCe3TJJrfGv0iaopO6tzNRB3EARWXyFF1Lxz
	7kKV5Kyb3kYZjo6AVE0uyKWn6f9w+ZWW80kr7nHk9JhhaA2noDELhkdzhPMKBB2yLM/nUdWQYCf
	Veqv7jzv5OE1T6uBA9c2BIukbbHd4aaVb/2C3GP7k3JxtzpXNUDe8OaKxQD9WOZM2YKsIvke2U1
	/7Hqv8C1rp7qdfza6kkLg4+vVTuZm7nDGQt0IYgGsG3/iN2dwm5c1F0PjkLF7PoUHHS0UupZ3eD
	JE5zO6adUGPhmvJ0+UmleXkzNDOBfWBYXwH2rJZ/CvznykT02gWVbm1sANhzate7v364TZt5+EG
	H1M4xVjD8HLF9RWACZj04+t8DKAwwjPbPNtaLZtwNYlFjK6cdvZtKfPERmTGiJicLaa1RRKRH/T
	S2Cy3QJBKz1dmCfiWJWVh20yApwk/z9WZEdoGKDbM9qK9RxxtUNd25qlx2CDfts3af2Yahx7NhE
	wc9jzrbcSqzVtc6ehlHg71fOgJWe74XhpO6Uqg9XJc0L7pkHUq0RZoqx2Vg5m5ElBGW2XTNwO0H
	Lsr85EoZ6QzJULjqRpBfTvR51XeCq+guq1EeYyJ9uMH6Mh/JB919hQWbKUfd1RcA7Md9vy0ON/9
	vsB9A3gjacIxxUg==
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr12806819c88.5.1798253712783;
        Fri, 25 Dec 2026 18:55:12 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm52781237c88.2.2026.12.25.18.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:55:12 -0800 (PST)
Date: Fri, 25 Dec 2026 18:55:11 -0800
Message-ID: <eea0da343d0b5a05d964607c5bf80088@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/5] Input: hynitron-cst816x: release gesture keys
In-Reply-To: <5312d67200e3251b2be08aef0a726d50d94fadde.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <5312d67200e3251b2be08aef0a726d50d94fadde.1791233147.git.daniel@makrotopia.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Daniel,

On Mon, Oct 05, 2026 at 10:11:45PM +0100, Daniel Golle wrote:
> The gesture key is reported with the value of the touch flag, so it
> stays pressed once the controller stops reporting the gesture code
> while the finger is still down. Report the press on its own and
> release the keys the input core still holds down on the first report
> that carries no gesture code. Report a key only for the gesture codes
> the binding names: the controller also sends codes such as single
> click, and the index fallback aliased those onto the long-press
> keycode. Keycodes above KEY_MAX are rejected, as that release looks
> the key state up in the input core's key bitmap.
>
> Fixes: c87a819bec86 ("Input: add driver for Hynitron CST816x series")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
...
> +	error = device_property_read_u32_array(dev, "linux,keycodes",
> +					       priv->keycode, count);
> +	if (error) {
> +		dev_err(dev, "failed to read keycodes: %d\n", error);
> +		return error;
> +	}
> +
> +	for (i = 0; i < count; i++) {
> +		if (priv->keycode[i] <= KEY_MAX)
> +			continue;
> +
> +		dev_err(dev, "keycode %u out of range\n", priv->keycode[i]);
> +		return -EINVAL;
>  	}
>  
> +	priv->keycodemax = count;

If validation fails here, priv->keycode[] stays populated while
cst816x_probe() ignores the error and cst816x_gest_keycode() does not
check priv->keycodemax. cst816x_probe() should fail on error instead,
since absent "linux,keycodes" already returns 0.

...
> +static void cst816x_release_keys(struct cst816x_priv *priv)
> +{
> +	unsigned int key;
> +	unsigned int i;
> +
> +	for (i = 0; i < priv->keycodemax; i++) {
> +		key = priv->keycode[i];
> +		if (!test_bit(key, priv->input->key))
> +			continue;
> +
> +		input_report_key(priv->input, key, 0);
> +	}
> +}

Why poke into priv->input->key without holding priv->input->event_lock?
input_report_key() already filters unpressed keys under event_lock and
input_sync() drops empty frames, so you can report 0 unconditionally or
track the active gesture key in priv.

...
> +	key = cst816x_gest_keycode(priv, tch.gest);
> +	if (key != KEY_RESERVED)
> +		input_report_key(priv->input, key, 1);
> +	else
> +		cst816x_release_keys(priv);

What happens if one gesture is followed by a different gesture without
an intervening report carrying no gesture code? The first key will stay
pressed because cst816x_release_keys() is only called in the else
branch.

Also, see my question on patch 4/5: do we need to keep gesture keys
held at all, or can we simply emit a press and immediate release for
one-shot gestures?

Thanks.

-- 
Dmitry
