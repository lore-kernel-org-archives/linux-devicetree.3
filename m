Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667102;
	b=mjZ5qmbG71cmt6D0bcAMasaICGycqcejlbAZNZtsmaiRVeADydou2bb8PAmT4pG0KWQu
	 d1JQ/H8BdVNGsIyHRrJ63d4ovO6fbeU1ZyWLUKIvZ5WaSW8rqzDldhRyddPXzU05VqR0u
	 maQ8GzG9V+jBV8ghzhNpwvY9a4m/2/gjSrTDpqGeTuXxp4HcDafo9MGHm2yg045DEDelD
	 FvMZBlx64prfzehLUaE22zDXbeqkM8s34155XCICUezQqlZ+Bgt8+myu1h4DDYkRvaNNo
	 jbvu68qhJiq02cS61yD4VxzGxxYAbvtLYjBtuHUgagELKi9bo4F5/0rVIFrbWX20BIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
	b=WmlGTXYUm2dmnc5/lNgqHvIe9JzqPKQ6O9lI3Wr+ieY4Wb9fC7jz3muqqK2DpkzUoojX
	 8FG78T26OrcruHz7YiqcYtqqCEFTWGprGKXlBmtOJ+LxTi+ClAP9JDP4B6zzcqDgmtcmG
	 4dPV+jeVFj8hY5IW32IRmx5bp30t25WshhqHXMjqVWPRwESReeLKEUTUHKKwBKhltbAvn
	 HMrcAczZyIs0vuHenMktfz1yLdOlDOkQGcYCKBr44oDNA4+5710P1Q4JB/8mQ1/PHjxBr
	 R3NmcZBMwFMQVjVHdv+W8Vk2tudOqJZlSX1fu9QXXVp8DbH2dYzyDkCV5WUXV1LlxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q0sby5vQ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F54606A334
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F54606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q0sby5vQ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so28855675e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796667100; x=1797271900; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=Q0sby5vQzcrAt2RR2YioBXC8cYmMinHsg/Ipx28kvEUZwprUCZxpzrtItgmDGcLxiR
         DRbzUiqjBYdGz0CIMfhZEt/e6d1bDVsoKb12p0kekmBfpEuaI3Kx1NBFExIpyqHum1I7
         G+VCQhNKOooZsvFhqwFFsjeV6ymyT1FURrDCg2W9LNy1xCabht2zS72uAVTfrFJrryV/
         /xBlfyL5WlJkPGMbjO1HJeU1G4VMCrsTLaXzvxpntaoFFW71AZ3UKrJgtAGEhwYwJ/Ot
         e2gA1wj8oNEnAvN9qNP0evO4OthwvtjL/x1ApqnK48MwwZuLuIzUHVTbt/l8oaelK5/G
         XzTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667100; x=1797271900;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=MfzjGOlKNS2RCpL8FhKtMbKAJ+U09+C2wMUb21pq85UkrmOFNG0X2LXLGFc9GUPgQz
         qWdkp4/CL0s9MQHCiMeK5LH8jRKuT0Cfa8W8BkUcf566ugPmf00OWP6iXYpqdvpXKFzt
         0q3lj8gsM16rBY+/5/IOkQyCKPbG0V152zl07QvvK6QUr3pVo8bnDAO4QNdPvwX7F8J/
         auJt8+z3KhgxqGMAGNnZvqomgLPunmzukDNT/dZ0q5htgR19w2ivBEvQ6tkGWYbf6Ube
         dyg/pE/u/Q+nx36XSnAcGsMhh9t3Az3V5f474sQ4RRnz4Hlp/zqE0Dv5daqEFU/2soTx
         b8fw==
X-Forwarded-Encrypted: i=1; AL+hErHfCGpPpvSHQSp7VVA1bzXonCX/zzwE8fgz7FbioFtvBqOT9xiDyHk4vNvsQMVIhu1DDVJ2wUKGzUja@vger.kernel.org
X-Gm-Message-State: APuU4Z9dfH9GChk5wFE4ciDUZX+2jg43VQ3JXorTQOzXvtDz/sK9sVhj
	IE9OmPjHtB3XtTTKGxOJOZ81sWvSG4VzE7PVDZNH0gWZ8MzYLcvmf3Xh6DygUREwxdk=
X-Gm-Gg: AZFdTZcphyLOAdFjH7zCTus765jcSHoFLE4Z9eGzhQ/XEEXOywjDmcgFqN6vtZdUMVD
	SfZP8lOv4Wb+OEFC70ghO74hpb5RIW3N76Oo/+6LbMG4KmQ+rCeZCxPnhPL2SRTTG9DauFvExVd
	Uca4uY7xDF2w/X5JEW9pAnc7KHxZUKA3+n2p7P553wULoTQvR8bjpNC+/bZbdsDotzePM1+5y6X
	tX50d92NTXsLf8Zp84ruZqJ4GH5ZWjAEgGPHH9vKtkWYq69VX6/Ri7c0sS/oUoHS0quaDMX7yDj
	eLS659e2FzxNOZ78LbskzmXrTXmv9oc/0xxGvJYDGr4nYPLIa4Xb79fys/hZQ6tNVbUkosszdFU
	/xsd/ydaUvFR8tnZS4PNod1cw4DoqldNvvH4x/OP9XSYEBZuCcomdaVXAlwq3DpWZzAfCsZFO8E
	zy/P31jVyUW3TDSM6ZolFjy2Y1ZVruwcRzF/DeQH/PXeJziTIH2HfqqOxrS4K1+WH2jWeYKM83q
	6o6C00UtmIWtC214tXPSX8JmzJUh21UE24cSP8Sz+pnfiB0jGajsanFqfU880cKjlfdtra4kUdc
	G1hKDGggYDJbHxUoYQusOJFjvEdZsLivhBf1QEfdStpEvSe7yeUeEak8KUwOseAm/Qx03H/RtWQ
	RlGN93wFVMut+BtO9rIheL7+QFVcfJoZsq/DWXUF5rq5ajWMh2tHn0vt0FskHi/wCXKrkCFrr1U
	JmpwsNwgoTh/0q2VvtqUNFvC4hrA==
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr259407765e9.2.1796667100530;
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm8921675e9.12.2026.12.07.10.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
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
Date: Mon, 07 Dec 2026 18:11:39 +0000
Message-Id: <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> While a passive trip of a CPU zone is crossed, the falling comparator
> is parked and the thermal core only samples the zone at its passive
> polling period and when the zone reaches high. Because cluster
> temperatures swing by 15 K or more within 15 ms (heating under load or
> hardware-throttling at the hot trip), the core's two-sample trend lags
> the zone and step_wise lets the big cluster run into the hot trip,
> where the hardware throttles it.
>
> Add .get_trend() to report rising at or above the trip and dropping
> below it, caching the last .get_temp() reading under tz->lock.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell, measured without
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled". That patch
> never arms the falling comparator with the trips used here, so it does
> not change these runs. Columns are TMU interrupts, peak temperature of
> the big cluster zone and the throughput of a busy loop on the two
> Cortex-X1 cores in million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  85-232 101-102 =C2=B0C 0.87-1.10  28 82-83 =C2=B0C 0.50-0.51
>   after   4-6    98-100 =C2=B0C  1.03-1.06  28 83-85 =C2=B0C 0.46-0.49
>
> All eight cores loaded for 60 s under step_wise:
>
>   before  3700-4450 104-105 =C2=B0C 0.64-0.66
>   after   9-95      100-101 =C2=B0C 0.72-0.77

So, the advantage of adding this implementation of ->get_trend() is
the lower temperatures, lesser number of irqs while maintaining the
same or better throughput (except for power_allocator case),
right?
This should be added to commit description clearly.


> "arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
> sustainable-power for power_allocator.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
>  1 file changed, 24 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index 6331bec60b43..c6dd81d529cb 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c
> @@ -80,9 +80,10 @@ struct acpm_tmu_sensor {
>  	enum thermal_device_mode mode;
>  	bool enabled;
>  	int fall_low; /* -INT_MAX while FALL[0] is parked */
> -	/* Last requested window, protected by the thermal zone lock */
> +	/* Protected by the thermal zone lock */
>  	int low;
>  	int high;
> +	int temp;
>  };
> =20
>  struct acpm_tmu_priv {
> @@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_dev=
ice *tz, int *temp)
>  		return ret;
> =20
>  	*temp =3D acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp =3D *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> +		return -EINVAL;
> +
> +	/*
> +	 * Cluster temperatures swing faster than polling can track, so a
> +	 * two-sample delta is unreliable.
> +	 */
> +	*trend =3D sensor->temp >=3D trip->temperature ? THERMAL_TREND_RAISING =
:
> +						      THERMAL_TREND_DROPPING;


1. Why THERMAL_TREND_STABLE is not used? Is it because you want to push
the temp down below trip temperature explicitly?

2. Example. If in physical reality the previous temperature is 82 C
(let's say two second ago), the sensor->temp read one second ago contains
81 C and trip temperature is 80 C, then this func will write
THERMAL_TREND_RAISING, however in reality it very much could be
THERMAL_TREND_DROPPING.
Why THERMAL_TREND_RAISING is used for such case?

3. FWIW, if you have base addr of TMU block, you can try to find registers,
if they are present, for direct reads, that track so-called PAST
temperatures. Their names might be P(0~15)_PAST_TEMP0_1 and so on.
You can get up to 15 previous temperatures. I am afraid that some dancing
with calibration and trim data might be needed to get meaningful data out
of that.

Is it worth to use them for getting the trend?
Or maybe ACPM has a call for this?

Thanks,
Alexey

