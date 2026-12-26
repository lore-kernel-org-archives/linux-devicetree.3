Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252155;
	b=VpQ2s0OFKJj8DmvmZ9TZkeX4PWVimTnkfB6oWaXiYUlQZq97qgveQNPrZZK9jABTFjcc
	 IDFAUjyr7o22njx921qdgQxsTmEcnN9pk1+Em9ttW94on9hqXIkZgDaffu3inKUZavzhn
	 xE+qJEyZnoGAMM24OpL/W3c6iQ0kbPEdIKzDk+qs1YkYFpJXIb3gSYZMb/tWnlwRh1bmx
	 fdAXcmjpNiFShDVAFkno0x7PsEDiMYzMWD4aAWItNLib7DVBoKHzk+nCFhI1OvNL1Jw6N
	 Zq/VihTWuglKf2vAMpOSyu45Kk/6QNbIC/nJhsH8wYgtER6bgLqOd12laInOIAqFNBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
	b=11xnZ5qRiJY8ogs1s4PsM44iYQQmoKPJTeAvNyoBnUFLBrSZiPxuexNeXP08aLWjcqSK
	 plu0kMq/a2ud9ExiNUB2nSMq400PpaYx76+l6gT3v7oqqpQCR3NpGUTPSRI2hRVZBQJxe
	 ogA0rshTB7rJFSJvbHcVyB3h0h5AicndojAoEG9chA3GgTCNE+JuTDENolkzIFO5WBWrl
	 /l6x87M/FSjJhIVexhCHDWNekKWJ8L0299pxo19n11NUQBNDX9OoRrxSBo0wDDzRwqbTG
	 i4e0sMc5Y7GAYvaztMTHRVjqD6YYEWHuLkvGMvdnopybmEf2CEBqYRzjniOyALKntPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmucwJMH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 93AA0606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmucwJMH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso8046966eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798252154; x=1798856954; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
        b=ZmucwJMHxo8z46U6ABN0SWIO51kKddQlm6z45zka3RkWN1dnlVWv5vCNG1o79ABYOD
         cjxX1petiMvcOlPEz+lyPM1652GS7ebAeYcbzBF+A5WzBZCfmDYOWVlT2ZE15EUQVk2T
         BucxB3GGEHBmFbWO2ok3mtBoRJlNJ4o4NZGq72orEIUnnpKjyFDigTLB+aTqWB1e+Est
         1b4Y0ivv6ZWg381HWyR11p8f2d7PvOy8KXarj5+c9OHCGC0q934+t2wpTpyGfOqZBx/1
         6MibgmbOMeCM27m2g2dmMvf5J2KV61BY8JP4RhSimFDqlVGNvgPWniP6dxzWJ84C+dEs
         R0og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798252154; x=1798856954;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
        b=t8bKF6OXgLuVyg+o+sX1qoXVW4QFGEFIyVFEX3zGCLB41ywdxmXdikSwFreCkRk+6F
         FVf8LoLR6xC6ph7z/tbsFtwJiLHqx1YAjP26QOgZpLhsZbqVEaGk/P6+bHAy5+AKXDOQ
         xr1PdJyNnbxDNEwVuskjN0gt8FTgbPBDHC3pGGH4Njoe6nDHhQ/uCO4+QVMaNehbR3C7
         EENnmf0gJuqJyipQ72MmmF2yjnb5vpVYiiiwqQviMRGiZd0OuO6/kJ4bUuK3ZdDxgkUm
         542iv9RCiginxdOLXU0uExJeAgDzK9hAIgswHVvjr87uqjYHcmvj0cqFGry4zDedZWWc
         NVCQ==
X-Forwarded-Encrypted: i=1; AL+hErGyxox4L1vM5ZXEIw+ydVxAjJDfvRubvt6kLWH8v5gTOnznfegYCzK1oaq7XStjD9kZtRzJSsf58V/c@vger.kernel.org
X-Gm-Message-State: AB4q+uFyqQk9APufmMYPGQLElACs43WwYiJN4/EGVYUb1Mx1YE8y0iix
	eyHOqG+d2JzA4Iosn13rDnSpWiMCAB9UWdcaiTAi1wRlxEx3GmE+7CKS
X-Gm-Gg: AZFdTZe24+ecEfDMOu46BoiPaE6g3+ZhJ2GQWDPzzCg2O5KtZd14VVgZzjxS6rRJrY4
	8jWfQvxjxSWYmpC5kQw2Wnd97vGvDD6TNgpHL2EIil/SMJsHLmwdcNglYaRJHF1whxparzESrVl
	XrCBwak5Ry/7ESCTa9thmhu4F5GXsHe48PwO8UNPvHMGO+zC+MmMkQXPbGcCzqKXvnfP9QkrFxl
	SItHF6VRzQXN+0VCdj77EZwwRkSExKol6UmD7bd2+Jv+7NLXbEuMYvF8XVoU/ybFY5KWzXa2pDk
	uWHe8hrgHvRDjGjXtvbezZZiYfZk1B7G627g3fL8U5416kgnL61rHWxU5X/sHK/NMnOJWFqR+62
	V4SDraqq+/Q7oSvRvn6CBBA/vTRbMAYbAxMizXE76Lz5ocCLORjab1GpxtXI7PdNBiQHoEPXVaj
	jAEelV6XgBNdiDFonjGstzQnuWFldPH/oO4jNnZHviAZERC58SkS00L5A/eYpF5rb5X/tJ9oBON
	89qvB9t831n8dmOhYqZz8A2RKrxdpRZyzIwNsF88dmR7858yqFg2YCeOzYyuN25glukzSABOZji
	SPjL8hXTIx75d1t3Whm9JbJtJyGXHL3m+4BrisbEewomTkWCWQLsQTW6GOPKszOVCceNNb5rgeM
	vuSVyg1BCaExdww==
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr18538453eec.21.1798252153619;
        Fri, 25 Dec 2026 18:29:13 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm768432eec.17.2026.12.25.18.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:29:13 -0800 (PST)
Date: Fri, 25 Dec 2026 18:29:12 -0800
Message-ID: <77ad1660f19497c79ed85a71baf08e6f@gmail.com>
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
Subject: Re: [PATCH v4 4/5] Input: hynitron-cst816x: time out gesture key release
In-Reply-To: <d73d26d8c9d75fa230e3dd64058acb65f45da64d.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <d73d26d8c9d75fa230e3dd64058acb65f45da64d.1791233147.git.daniel@makrotopia.org>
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

On Mon, Oct 05, 2026 at 10:12:14PM +0100, Daniel Golle wrote:
> The controller reports a gesture code once and can then stay quiet
> until the next touch, which leaves the gesture key pressed for as long
> as the panel is left alone. Release the gesture keys 40 ms after the
> last report that carried a gesture code, so that the release comes
> from whichever happens first, the timeout or a report without a
> gesture code. The 40 ms matches TSC200X_PENUP_TIME_MS, chosen there
> for the same want of a lift event from the controller, and has to stay
> above the interval between consecutive reports of a held gesture.
>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Does the controller actually emit repeated gesture reports while a long
press is held, or are all gestures one-shot events reported once?

If gestures are one-shot (which is what the cover letter and the trace
on v2 suggest), we do not need a timer or spinlock at all: you can
simply report the key press, call input_sync(), and immediately report
the key release and sync, similar to
drivers/input/touchscreen/iqs7211.c:iqs7211_report().

...
> +static void cst816x_release_timeout(struct timer_list *t)
> +{
> +	struct cst816x_priv *priv = timer_container_of(priv, t, release_timer);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&priv->lock, flags);
> +
> +	/* a re-arm while this waited for the lock supersedes the timeout */
> +	if (!timer_pending(&priv->release_timer) && cst816x_release_keys(priv))
> +		input_sync(priv->input);
> +
> +	spin_unlock_irqrestore(&priv->lock, flags);
> +}

If we do end up keeping the timer, please use
guard(spinlock_irqsave)(&priv->lock) here and in cst816x_irq_cb(). Also,
input_sync() already drops empty frames, so cst816x_release_keys() does
not need to return a bool.

Thanks.

-- 
Dmitry
