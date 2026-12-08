Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765325;
	b=ooHifKB/96D+gD+0mdiUaLyc/GhOw8Sdx9D43hDvmyPK84fuqbj9aEOz5ZPZPyEe2qEz
	 6QodWir3G1HF4t6JoyyTfy+XTNlSxYuYmxtTV8yHbvKkbBVsEQwJPHDLkCzybllcgfV+U
	 Dod5yvHWkyvkx7ZJiN2lrO6zXj0X0ezYQFSzfU++wxjHzpL3LZ61DIt5uJw1bGn6q5nT/
	 BY1QHtjYI9N5HqfPfXQtp572ttgQkZS71PI1obOSmV0F4j8xHEUocOUSh6HU0Kl759xu0
	 V77CitFnc7CA4m2KPhuKp2B8X75Aid7mg+IRRKrVSQ73AF9c6W6Lb60CLQesMICMK2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
	b=bgWCk+63qcTx2l9Eh8o5/ipA8lov7iEG/GcWdUj1344kVFNZ8vZFTt1NGoY6NnlpD0MC
	 UaeOpla0dPOC+x3LjLT49qoZ5f07o+9bmTmiV6140uQY8b5/erbFx7aDNKaSPm/ZEwtwP
	 4rEfZwleQF9UiJ83xGDECd3awKeZC06CYoZd0UmCJCS8pklv5IKeC/JD6KfmtvO6cOYOk
	 P6gemcmV/Ib50D7kInFWJSi52jlpYWcX6nCD8dFXocDJwwudSJMOSFgPi/fgAT7110RA9
	 aBYD0bOPPCwI8S8DhuvEaJ8Ee7cty9KI6tUP2Okdkgt8u03lBxvxu7DLXWuMtgeTIsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A3A606A33A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A3A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso13735966b.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:28:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765323; cv=none;
        d=google.com; s=arc-20260327;
        b=MmBQX1HEEoyFXeKAHNyMlYmGJh5AjeJqynaU3K3qe9MiIK5b9wKH+wEVeQ9Mo9y0qP
         dO2P/KlqCwVK+aB3UTS0CFZ6HvbQIK/PpI+MXJ4UuXEsosrDbLbSeV4Ur26Y+4u9nqSY
         Q5ixm/T1yf+4ach1Pay7JbFl2W8WLVdvZl9p9vHTDzXzJVsABgklFIH9N7O9jyLvTAPP
         mqf7ap+E6xPri6fyeTxTmVRc2neI5DAlJCnqNKTRjxVf1W1nCRU/6DbFQ7WnAhJDYnuw
         rvM2Hw/hpi00pnPDvVorUFnuWnolqs+B6ikLOfJeI+VQ2XEezEB//podzG6Sw2W2FKSn
         c9vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        fh=tTPRcVYIdKPeXdst900x2J7x/baQr6FctW1UJcsuqO0=;
        b=H8QemBEGA5i/yYpG2VKj+Vma4JxC7HvPvR98D6ofLbtZAaL6KeAulsIA5zUD5Uh0Dk
         6E6yDgabcn6KBCrLa8hjYSsYtUmEZpLBG3PQSMwfyP91xXUYYK6kAlTsKk17yExl3RsE
         fcwdV+0HTmo2LWECGfMBgTgL8X5FC5aFrQm3NiNA+s582EWUk9yxL+XMVp9tUQX7h4uE
         lNyF5+0rQ0RoO/RlHnEs44P3Nnd/N+VzMXto1VuBtpQVOYv5rSo69PBHOl7mumAylIop
         dlK+7bnyKqyUhgQn53jplk8pa2aswnTLTQB5PtwQttn+03jYOF8uiMIpk3SGEiFWV3/u
         F2NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765323; x=1797370123; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=Tg7BjF0MpkiE5gHkYBt9dpBAEhyLJ5KnrYN5ir72chQhjPaftgtVnDquGeiEkJqqCs
         0Gn9BnL5QXRzNedsQjXB00O29Ms6Elu/muMB3cBQmK8bT/9FWStn/AwA2s+mDIEcKrEI
         ANa4zPmnY4dND6Ub5jn+51OXCijT9IYjbrtqW11QahVdUrUU3JRKW5Jr9zvZ0v88kZHM
         2S+tVJU9G7ft1kUeLtg944DoNFS7DsLUyz7KJRPRyjDn9+4u2quh6BdeO7JGKf/N/mwY
         F9gYHXarEINHhbPMSPsMe2gZRter1XfHAkWjxL2MzWEikhUqmJwJ5QsAJvY98U+xV0pM
         tefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765323; x=1797370123;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=Y7G+TwpP3vgaiMDQGoRsRwN2MzaHmU9N9IoxgYR1JHhMTnZArglxWYuP2wAVnd9GSQ
         t+Ik0pQMc/QymUjWZTQiE9NZraZER0eWBDwmtHru30/FwHAlve0GbjaO7Qe9BHgR9EUb
         uZUOwLjDdIj2lhPiaaV8UkuIWFMvTpIp/R4IPUgXLhA5q1IvgP2/ejwuoh8EBg+IU747
         X4PHSVfBzOyqqoJljYdz7o5Sm7ChNFSGw17TaK1ec8L0AnDeqD4gjJwxU/xFZVnK4OR5
         lzQZ3bUEtTFHXnD5MrUubXoVyWHO5frulSK7z9637pcgwa1QKmE0kizKJ72LgH9ecwIp
         Xheg==
X-Forwarded-Encrypted: i=1; AL+hErFG+PK7Q3S/WVIt4/A8ZDbI6mJqWHWw+u8M6CmaBkBYU7V/hTIvzpCU+0WK2iwIeWIwROWfXK0CY30y@vger.kernel.org
X-Gm-Message-State: APuU4Z+buL2Z09yLG2L2Vvo32NAsigLjUw/B5nvNAi1dKBuXcjsDvs2v
	MQ790X/sUQt+c8zk7XA5SC5h18EM3MHM13lFyRcCSW5wiw+UHjzz+eEjC1H7VJLJjuUlrOwAXdy
	SVgtWPtpZ40ydJ4BZRrflQvwzA2qzAmQ=
X-Gm-Gg: AZFdTZeDdOeNh5/fTq9cuKu4CUVYxoqRaoT+Cr4yPv/oYwlm1mqwU0YKDQoKkxg5rJ0
	ff+AL9bfiw/PTix3MNVMBjxoSfV+OTS7DBcP0iETmeqOLXrY5zpRT3YyHX9KllXrUnJTdQPdqaE
	LyuWzN7Meu4Orvv7gNBP1TtlUgAMgOOeMPuL/W1CEHv3tQdLRuZasod38ywVq1NcW0NxPNK9BPG
	4z+oAUCj+9lzW//pv50wMOrYkyQlbhTnbjjS/qTyoFkypaAsx8aNfxYhZSr36FmHCqYBbwYhDsN
	X+VgV4IPDK2krFZLM5elPKAI7nS/bqmas2l9TpcKP+r6REh0mQpH9juzW/GZGcUiiuBuP+XvQUI
	Fz3MJmDHkIB+RB6eVYpoaE6g6GtYu/FRib9T8EGH3QTJHPdNB3YKp4kRtRA==
X-Received: by 2002:a17:906:d54f:b0:c53:c75d:762f with SMTP id
 a640c23a62f3a-c55966f0823mr49311966b.43.1796765322958; Tue, 08 Dec 2026
 13:28:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 13:28:40 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com> <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:28:40 -0800
X-Gm-Features: Aa3M54oHd67J5rvSW47qCYoS9wZDgceqTi6id0eLmWC4alCjjNQd9mWBK9MghnM
Message-ID: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new csiphy_stream_on()
To: anusha.nandi@oss.qualcomm.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, bod@kernel.org, 
	vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com, 
	jigarkumar.zala@oss.qualcomm.com, hariram.purushothaman@oss.qualcomm.com, 
	akapatra@quicinc.com, bryan.odonoghue@linaro.org, linux-media@vger.kernel.org, 
	krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org, 
	konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Anusha,

Thanks for taking a look at the C-PHY fixes in October. Is there a
current revision of the series you'd like me to test on the Snapdragon
Surface Pro 11 (X1E80100)?

In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
CSID-680 selected C-PHY, and the rear OV13858 still captured over
D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
live register trace agreed on that rate, and capture worked with
those values on Linux.

If you point me at the revision and its base, I can retest the front
camera and check that rear capture still works.

Thanks,
George

On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
<anusha.nandi@oss.qualcomm.com> wrote:
> Hi George,
>
> Thank you for bringing this up. This will be rectified in the next series.
> Overlooked this.
>
> Regards,
> Anusha
>
> On 10/17/2026 3:48 AM, George Neacsu wrote:
> > Hi Anusha,
> >
> > One units issue showed up while testing this on X1E80100.
> >
> > camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
> > frequency. The media documentation defines link frequency as the bus
> > frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
> > also has the factor of two that makes the C-PHY symbol rate twice the
> > V4L2 link frequency.
> >
> > For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
> > for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
> > mode programming was also observed live under KD on this machine.
> > camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
> > frequency.
> >
> > phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
> > rate, so passing link_freq directly here fills hs_clk_rate with
> > 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
> >
> >     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
> >                                                 num_lanes, cphy_cfg);
> >
> > I instrumented that path on X1E and get link=1200000000 Hz and
> > symbol=2400000000 sym/s. Capture succeeds with those values.
> >
> > The qcom provider then needs to keep those units distinct too; I have a
> > separate comment on that patch.
> >
> > Thanks,
> > George
