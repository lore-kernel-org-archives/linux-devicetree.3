Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037001;
	b=Yz51thWixFPhF+TFon+27fIr614JkMGIbjWtaMq2I0CHw2LzviNpxUoAMcvGIj93C0ry
	 3x8kChly1WRhWh3kLjK3J94+0tOZ5MKHNcmYcgetcFtBZ/zch/KyeGIKNp2fcod1G6n7E
	 x6+c02KsACT7CKZThxSNMRN8x9rkn0ULxxl+fvjM+aADegeCtY67zKKYpbTSe5OE2KOUy
	 0j28dJ8CWjwLcKYrHVtH1xtkXJHXwN1abs8T0bVBpE8VUoofAxNHfsQlyRUX+UEcmGDAo
	 oZ8bedI+O34Ce1LP43L+v4xvp4VDbOc4PtuiG1a99UnQI416REhEfbMqEwcIT8kC4ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
	b=s9k73yGC1bk7NETcSpkQCTA0vpUc6KyyWGeZ2Lq9lGkYhjJ5IqCBWfzVQKY8CAnmcezS
	 lg3lb21s7gE9mj59rQjzkuSKY6LQrInAmOtVEBo8VZRJOJHpk0kjtjNJtTCYUAif0yW1P
	 vXsThR4/7saE+Ip2ubLSG9eSA3FJCni8G6gy4G5Q4KMZ9qdnDIorHz0HbYPdxXWvAbMQI
	 H63jBDGPmuasexbLheeE4PRFjZzXnPo4tbsP2hOP4KRwAds3eQl/+p9m6aHFb/mzzDK2/
	 e2Fr/5l/yi/5vsN6mnCQ1udjkfjL32k/q2LjheVegDOs/A3TJcTvIJbKgXhqdCywEKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwfWMAOR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AFB606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwfWMAOR
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d07494b0so13535077b3.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:56:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797037000; cv=none;
        d=google.com; s=arc-20260327;
        b=ol8BZ4nGjmXFVUme06B8W6jz+10jSQ2WqcIRUh1RobjGlAm6yusgaJvlsYq8lloH04
         Nd35KYKAgNvWw/0+ShWzM6vYJqZAYoamKnD5o53u6ECQaTwz4d0mYE3nwEUZ2fRd35ok
         S9KnqctoBgQT8iZ8pdBOlml6X7rtrrchWXRNaFUhyEikJFDxHogvKHk+z1u4gadBX089
         /NNc4W+7lcUf6BQoUJEEgBRFplh9JDs0J/NX2O3hATXGcQddZNwI1N3ZGibhCTLWHoJB
         pmP8Itp6RoBCYJfqFcseqIkgJvVOpCwrIS6zTomSbFlwL9Ps2dCt1ePWSCv8Lh+cUPMS
         kGGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        fh=6VV9oB2kbFvdZHo6U2XzoyMK21TV63NxP0/wEg8TgKo=;
        b=jnsanFgFxE3cAPuvDT0qa2GwDWqNuPGHmdA23G47XufO8HTopdWRoEwDeeNDkXkjRG
         Tq0Y3Dk96rymas4wsWhk8n6TBQKIWDy+LQSQlhzv9N8ZAH1ZD63Tr+v69nVFZk458aLR
         Aj5z0A0QVDmQrelFgz+kMIZPZ3S3zdr7PRY9VBiSBRo0pWGKapLtNPlWfcCNp+9JpjTs
         xOsPf41zZlUOmb6LVmAC5FG2DqSUwPIepbB6y5XJWtdT7CrrWDQn0glWhtgnvelu3ruQ
         P/i1bU7FP0sRPlEQjIyUSzIrSZxGijxMI1myhrBUAe1HYPaWBuVBvM2Npxq1qLmRpSw6
         re0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037000; x=1797641800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=CwfWMAORPQf0IkARn2/TTU+Kb5xHvIHEj2y3DcZQ+VV/uKVGg2+bIktWTP50ceG090
         /7lLFgCINSP1vN2Pw/y0m8it0nM5Ms3/NWHcH8o683p23NPq9QUWj81WzqcrM9JsIKIm
         mFL+yH63jtPA0Ht56k43Q1trKOcLs9UgKOJqqh3DM3yUxWvV/0/0gg7th9+iom92oo5h
         QJZvk17/TOcHYDTZsJ+EQS7S8dUsl/qEA7XkS6iDllKX3SPjE90qdI9wW+Pc0AaNAg5z
         6HzY6OHWdHWnKqa5oYMZUbWaOPXHXt/rmFJBFEuQiFLwndLji4oQ9Zj7J1lCJHEZkhCO
         MWmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037000; x=1797641800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=MeE/qnGsRW9OE2BrjWDV0XcBbtBDFJ0RtliBGocJi7TfJF8lqkKlGbXaWi0DYw+ACN
         fmZIynbjwLJ5eBL5Q9JYL+gQcX9+AKsh9XurTyGOOiQeSkTkq+rRKUmvwNXanWO2DXLr
         JAmTFGei1qF1mPew3K/do5fmfoOUcMvdKSsR6FE5Ka/YLOuMLrNt0mAX8oNrymKEOww7
         xqRBHaR09Guyl178I7s/Cc1/H4tvAQ1YfGtINmpYWjJjDdoQ4AuvjfkzHnBMgg44I7Y9
         VwdRFdmuxByosgb1qnOq/brMyYBnSVIbJHFUgVdOp7NNjbSgYHz2tbiowONGVD3Gfqzp
         g1wQ==
X-Forwarded-Encrypted: i=1; AL+hErHp7BFBXlAQTdx2fj+R473ZEFrH0Ocz2uVAqtqmM/+Q7xZ/2LwGSQXl4kEoSveZdHZ4HJaph//P19z/@vger.kernel.org
X-Gm-Message-State: AB4q+uHoXPND9lzrLMLsDvvuDd6Y8+Cw93DnjylMO5XFJlvUc+bhjgFv
	nELV3spKdpiMTV77b3MugW/LBC6xnNZZ0fCh5FUgfQwTxd8AQWR+ci0I4MKU2wiCG/54Ri3vLzP
	kEEnT9IAY5BfrSWuuYp4lY/B9agTFrg==
X-Gm-Gg: AZFdTZcaiJan4NY2njZe0bLp9sNpKCxHZkOsBQiI9nG9QAi296qgfG1yFmtP4jSGRtu
	5Jo9QgsGr4JWlxB5EC6C829Z5+G9l0wn0UiAkOpQfc75vKVd4gqzhxlbrqN9nrOGfbTODBxYpCX
	l2axjUp8/my/mXFanNMt3PvhtA0GgcMZtFzje0t+aWYj7mWvoyiPq7EWTjtkYI9d3UxPWA7U/px
	oM4CLaYLrpzxAD2wNqrd6YSzo88BlDcXJao7hX0Q9hbvZQF+CFoAdgfLdWf499Boy/xdtZ/YhKg
	AfnGElhTskOQRJl+5A4a9oLRMcnqf7y0XnvbRZttcVX2ogjXqf0J8mxKgRasLwIaUbRB/J4Cgid
	LfUbIb5bYw6fwx6cs5scvBSZqSRvlvbf60mXW8tao10fGTQTKQW+0vNirTXKYqYy0RvzAJeP6Up
	UQFkPh3vQsN8SRE3u1XsxhoHeR67WoYD7RN6gWIWSyAck9SPWohjbmVuSIPg==
X-Received: by 2002:a05:690e:4011:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-6805e65fc40mr470225d50.6.1797036999808; Fri, 11 Dec 2026
 16:56:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com> <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
In-Reply-To: <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Fri, 11 Dec 2026 18:56:28 -0600
X-Gm-Features: Aa3M54q-7CbsMnhhhZa4M4RleScWZTiRe55GD0l3kebB5KEDvb0jHE50pjODkO0
Message-ID: <CANxy8yQG6rE0F-T8w+vg+8HvPHUCOksKH=d3wOkG+t_quzW+=w@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Andre Przywara <andre.przywara@arm.com>, 
	Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 06:31:53PM +0100, Jernej =C5=A0krabec wrote:
> > +/* DCDC6 is not connected */
> > +&reg_dcdc6 {
> > + status =3D "disabled";
> > +};
>
> This node is redundant.

Thanks Jernej, I agree to it.
I will drop the node in v4 and keep only the comment line.

Thanks,
Rajan
