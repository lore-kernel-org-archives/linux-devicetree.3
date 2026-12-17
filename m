Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547399;
	b=Oq+xGSw7wQW+2aIwmv1nCFgbN5ZtRD35zVkA/ejI+/9Ns3v9g4ZXsbV/wWDHdYnzYG8d
	 u4cQi87W397D8lfxRLi1XNJgjzCSGwu03MQpXnVs7ohAiDdanp5VnqQeKGp5oaM+RvO0X
	 fKl5r/Hsn+lxul8Yc7M5NlXURXcny9wbZs8mUqP9VOQdzoorL5W+sR8rPrU18F9EHoeAv
	 aBNhNA288RoYY8c9ejRhHB1X8uFNt6iMljEmNd19erVrNCrtLfSY0h6TlxLuowk2GyFS9
	 C03lU3Eo4rV8t8swUc90y8zNm3mMNARdLFWXM7+SzEOi2Gx4TBcJjF9iKXjHYpd556w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
	b=ivU1KM84XAKfBKbWej+BCwRxOntwnBC1rdfdjpNaAC082h30xqwEMSmcF8laNs9jd5jT
	 avyKbnecfHbQzDh8L7HgkaUIzVRxtuBvnY1eF3GaRjSTZzoFwD/yOFFNUARmfhAa6ZhLp
	 1v1jOeofpLspJPr7SMHuPm4hsIWBJ6V3RcEfxEhMMZ4opHBbBrnGSK06ymnVqPbZRQhDt
	 nwcMrBPwimzO6arPftC5O9D/gvO1krI0OARQdFc2KxyZeTb5vo6dM2jnh7ChfwbnhG7UA
	 Q5y7XhseeAOj7YF57mX0pVtIcfh0zWQtiIhkrxzhKF6YEgYR2EgmXaoF4UONCTnCDcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IS4MiMpM;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C85606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C85606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IS4MiMpM
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c56afafe3aso197892e87.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547397; x=1798152197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=IS4MiMpMvOe+tGmIS+kfq0TFzqhc4yxb0RYu06+q/eRuAmulWhjJdLiYa7q/TqiUla
         RMQjlcO3QxrD6ypJGpA/VqLJsPcs9E7kjPWWpcZ2MG8KMKC5aya4DtWlxu8kQ/a5xo4u
         fh0Uv3+C4VzbcDJ171IyzqZvmEMjNQA+l+EBk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547397; x=1798152197;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=tECLIehx0+o1IrhLOQIIMmjmDi2pkn3AEniwDnXGf5EWfBFs0IKchQvOrDhQbQ+4R5
         +JGCZ6NsI6wA5pXpmI3UJw2aPEqRan1FWVAzyO0g0i14dwR1Y9vjJE7VemtHBgg3HQF1
         CRvjfMgmvN02/AkGtoAaClSL3xtTFcoi7OG2tFnfd0DWQwAlqFySKp23cvpzQ/Q4h2NA
         Rm7KYfkkoYzcuGHaPzuPBblhvGgIPmhGKPOPyeFzhYNXjAAMOXHQjQDzoZDaMvv5flyP
         1BUPzQvNtlbQJ4FrN1vIAxkwD7g+UBB+iDbmZGKrk952FIcZJ58PKPM3KipQeFThdx4V
         vIJA==
X-Forwarded-Encrypted: i=1; AL+hErHML3GbhkrAtrboLdfDUM9Baz34zFPPXKD3qVXG9j0VcqiG/NgHq95YcrFMCNLMDj5QFh54nVknupsb@vger.kernel.org
X-Gm-Message-State: AB4q+uFDuGTsPKBY0NdxjCll4lQZrn47Z3bu1QRN4XgrqSe9XEur/qEC
	jZ5MktaWI2BlTB1AHDIVtrvA9t8HZfGGCF7viQCjs6bbnlF93X89fiQYqsVK/dMk8Bf1FHmsvJd
	aV+AIMKhN
X-Gm-Gg: AZFdTZdq3vfZDwNHu09NAQLVotzaAwGN6b/pR2qCLPSxJLEMMXbbJe44AmxGJtGOOp4
	+3lfJEmxYf3g2cE95OXSGi1G/473CK074FhC8vpZzBwfqKEkHt02azB+XwoB93bwj70MWY32Jfr
	/HdRjWOLwTuObM+Va7tkjhFAYW/zkEBP35M67W/fFiy0jACoNNAJPxKkhpJlhU6mtYBDHYnYZb3
	UHIkRh/1+4E1pxXVvcHQ5WL6hViQqXD6yNvZqWkf62f68w6WS3FJUO1dnoLCnWP5JQA/buNH1MJ
	XOzWF8NMZHxNEhe96oILfFTr3ivNU0NCncjmPQF25P//JSXjrbpwDNszRlPwtgR6mya1pP7mIsI
	2yxehWU6l6TEQHWDuKeZquJ1eS+Y/0gfbslc4vvhT+QLoiIqW8l7G3xrDTp2g/kb/aRco2uiOrY
	UrnmaoAkuG4JhRWDX4jzptTuI0hptHG1wfdK2Yoe6j+C8OuZgQR1Af0YSU4kPWs788B0mFpmnuW
	xbOPHHo2+V8o28h6wTjwGRd6h8d/cQZg+fBU27jM3krq3nZmz0tHBDFLwCv9wNhnEimU5U9rV0C
	gRixijNxE6uwbJHTDImMtXwG4fMalgrGLq7mPdWU2vRuspDahwZbdlbzuL5XtwdZcM2IrdEqXR0
	MP6cuxpW3gnGicg==
X-Received: by 2002:a05:6512:32ce:b0:5c3:36ad:3736 with SMTP id 2adb3069b0e04-5c55aec2962mr904368e87.52.1797547396693;
        Thu, 17 Dec 2026 14:43:16 -0800 (PST)
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com. [209.85.167.54])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb95f581e7sm6579091fa.9.2026.12.17.14.43.16
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:43:16 -0800 (PST)
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso839515e87.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:43:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0xOKOpK9swSaEDq75jsOK3VCdEHDWsOZtAv4YR0h37dvCGpGbGBysvTLGnyLVnw6t8LwT6kU1s+4E@vger.kernel.org
X-Received: by 2002:a5d:5d85:0:b0:4e5:1d33:66b7 with SMTP id
 ffacd0b85a97d-4ec1d6a4e11mr5463947f8f.34.1797547047902; Thu, 17 Dec 2026
 14:37:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com> <20261216094143.440240-3-vamshigajjela@google.com>
In-Reply-To: <20261216094143.440240-3-vamshigajjela@google.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
X-Gm-Features: Aa3M54pwS210mVn7LuxwH9GpibhCGCosc_IatCT_rGHbDfjZjIDOY6ZnPR-6GMg
Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] spmi: Add SmartDV SPMI controller driver
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 1:44=E2=80=AFAM Vamshi Gajjela <vamshigajjela@googl=
e.com> wrote:
>
> +static void smartdv_spmi_read_err_status_dump(struct smartdv_spmi *sdrv)
> +{
> +       dev_dbg(sdrv->dev, "No response frame & parity error: %#x\n",
> +               smartdv_spmi_readl(sdrv, REQ_RD_STATUS));
> +       dev_dbg(sdrv->dev, "Read data frame error: %#x\n",
> +               smartdv_spmi_readl(sdrv, RD_ERR_INDEX));

It feels weird that the above two calls are dev_dbg(). Presuambly this
can't be some expected/common error since the only time it's called is
right after you've already made a dev_err() call. Should you promote
those to dev_err() to match?


> +static void smartdv_spmi_read_req_data(struct smartdv_spmi *sdrv, u8 *bu=
f, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 reg;
> +
> +       while (bc) {
> +               len =3D min(bc, sizeof(reg));
> +               reg =3D smartdv_spmi_readl(sdrv, addr);
> +               memcpy(buf, &reg, len);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(reg);
> +       }
> +}

Officially, the above is broken on big-endian, even if it'll probably
won't ever run on big-endian. I think it's slightly better as:

    __le32 reg;

    len =3D min(bc, sizeof(reg));
    reg =3D cpu_to_le32(smartdv_spmi_readl(sdrv, addr));
    memcpy(buf, &reg, len);


> +static void smartdv_spmi_write_req_data(struct smartdv_spmi *sdrv, const=
 u8 *buf, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 data;
> +
> +       while (bc) {
> +               data =3D 0;
> +               len =3D min(bc, sizeof(data));
> +               memcpy(&data, buf, len);
> +               smartdv_spmi_writel(sdrv, addr, data);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(data);
> +       }
> +}

Similar to the read function, the above is slightly better as:

    __le32 data =3D 0;

    len =3D min(bc, sizeof(data));
    memcpy(&data, buf, len);
    smartdv_spmi_writel(sdrv, addr, le32_to_cpu(data));


> +static int smartdv_spmi_build_ctrl_reg(struct device *dev,
> +                                      const struct smartdv_spmi_config *=
cfg,
> +                                      unsigned long clk_freq, u32 *ctrl_=
reg)
> +{
> +       u32 max_scl =3D cfg->max_scl_freq ?: SMARTDV_SPMI_MAX_SCL_FREQ;
> +       u32 prescaler =3D 0;
> +
> +       if (max_scl < SMARTDV_SPMI_MIN_SCL_FREQ || max_scl > SMARTDV_SPMI=
_MAX_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "max_scl_freq %u Hz out of range\n",=
 max_scl);
> +
> +       if (clk_freq < SMARTDV_SPMI_MIN_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "i_clk rate %lu Hz below minimum SCL=
 %lu Hz\n",
> +                                    clk_freq, SMARTDV_SPMI_MIN_SCL_FREQ)=
;
> +
> +       if (clk_freq > max_scl) {
> +               u64 div =3D DIV_ROUND_UP_ULL(clk_freq, 2U * max_scl);
> +
> +               if (div > FIELD_MAX(SPMI_CONTROL_PRESCALER_MASK))
> +                       return dev_err_probe(dev, -EINVAL,
> +                                            "i_clk rate %lu Hz too high =
for max SCL %u Hz\n",
> +                                            clk_freq, max_scl);
> +               prescaler =3D div;
> +       }
> +
> +       *ctrl_reg =3D FIELD_PREP(SPMI_CONTROL_VERSION_MASK, cfg->spmi_ver=
sion) |
> +                   FIELD_PREP(SPMI_CONTROL_PRESCALER_MASK, prescaler);

FWIW, the fact that we're jamming a "spmi_version" into the hardware
based on a "compatible" string feels really odd to me.

I did a little bit of research here, and it sounds like:
* The controller actually supports talking in both "v1" and "v2" mode,
which is why we program this.
* Whether we're talking in v1 or v2 depends on what else is sitting on
the bus. This is more of a "board-level" decision. Thus, it doesn't
_truly_ fit something decided based on compatible.
* I guess you had a property for this in v1 but you were asked to remove it=
.

Realistically, nobody will ever use "v1" here. I would say it's
slightly better to simply hardcode the "v2" protocol here and take it
out of the "smartdv_spmi_config". If someone ever comes back and has a
reason to use the "v1" protocol, we can evaluate what to do then.


Probably nothing I've said warrants a v4 spin?

I am nowhere near an SPMI expert (this is the first SPMI driver I've
ever looked at) and I haven't manually compared the driver to the
downstream driver or datasheets. However, the driver looks clean and
well-written and I can't spot anything wrong with it. I've also run
this through some amount of AI review and it is similarly happy. I'm
happy enough with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>
