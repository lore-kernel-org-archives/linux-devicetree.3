Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736067;
	b=zdqFk2U2uI0xKxnQcQYcE4RWHGaNiojmvgeTYs+mdSRH84h8iJniHuwh59MeIz/WKvoH
	 UwT2qvL+7aXR+WfQS6vjp3JODDb1XWqVR65TCiT9ZwYE5MFa9Hz9NPLx34NvMrsyd5I2o
	 UYmcNHEWHlXNkRhVyvq5sF9KuB+tkuLORXmvbXxC/0WmXCyMwnThEc2GeUTuJriyKyFeS
	 O98Z0qRYG9VmrxFvqOI/INskgNdBQLxV5/t/F0fh6Vs+ZZjnXCkVNSHfvZxcWDJSbikaY
	 qCVawI8VY7PhW4DITbo98yNW/Xp5YhOtPEqBrn7KR/3a6+g8DE3ow27nzUbOGDy/p8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
	b=Rum3w6xgIOXlEPcmYN53ggft6Wv5udcE/1vRsuIeDFmCJnL4ru5Bh0cfYR6Afr4rtLFh
	 m4tqU+VBvgStg1h9YT2nSYPoqI5QiyXz3O6eSZsC607yk9wrzy36Uvd7GyMYBsn/ZDgmW
	 RrF7XN3gjI5SkrPYNT8ZU5jDlaLQ51IwoG4TdwDVKW06eogLgI18urZ81BX0OsWGT9/0i
	 A2SvRFV+PmCTWfArYWqtIA/7PXshY7cTFyFU5L6tihGOhb69jQSwd+CX3ElCiQ/0Nvwzs
	 56GZODrLWI1kauc8fbL3lb/ogegsMiZhQrD0eSG1iNOIdFdsLt8Tc7UYao/vXmuU84g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D16VwfNm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51837606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51837606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D16VwfNm
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67be1e468a8so2850205d50.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:21:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736066; cv=none;
        d=google.com; s=arc-20260327;
        b=Y61b/rOufavAke29orsNawdMfUHVKuJfoViUSKoDVkOR9Umb5KAUVQoV+FlHHQ36CP
         9hPdJUkjuT9U6bZNE/f5Cia5hCmgXrzRI9M0s0I7OR/apeQI7RH+Nj3PaKwPhKTgyMyD
         B66+fYDcHXsFkLtoJ0Urie9r4tCQvnmCVXjXawpBC9uo5m/OilLL6SgU+AHM2FPh3wmT
         DZvrGLqe9czr82Scyy9wfykWcUZjvWlTQA8YdQZwWCJuOlTdSCLJoBqEDmtyhT0IaLYc
         dGC542giaSxUQCu0gmsMMfig1+88u3ax+lPYzPv+i07FRTW6eRUwuqyUqbAnK7AQiu+B
         wj9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
        fh=fP92DYGUb09POXEMtaKJ+GW76sSP6eDfoHUNm/kIgFU=;
        b=Fj98HJBSfLBihhNYgw3ZJTwSknAffmEwBnCzY1aDu/O26H1sqFvBwE1+BCNdYb+bqA
         oT1a7l59g6G8LuDoW8wORdZLjpB2Mxjhz75ASTWDyGv8Zia76HO2tfWuNRKLFHGebrdd
         PeGmBFSq5oEQ5tu1Zgm0dlrY2gcCxcOcNw1N8lpXW8Hd6PMsA5yPXbhimrviEOdn5lg4
         AUbWLEcfZbGxbbY7iEd6BHekKAUqjVgGpTgaHw7jdgJtbuYpGd/agl0wN5RiSm7pxSUD
         BZ54A+HE+21yC08fnRpSUG1SylyaNcr2/w3iDXxTWHmKWIc8Nst2rlThQ1CasJM7q8mk
         GB8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736066; x=1797340866; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
        b=D16VwfNm0kt1WfKnhYPlwtnkGM+S3iajJa4izeMZG8g+8zEA5hE9XH/UZXKCi2IDqW
         c6khySkkjHqdX67PT8gCchmwahESP/yhgCIMGvLohywrFNTz/P5ASIkQ7bXg56IvcZ8d
         GU/zEwYuW3BvPc2K2x3WVb79IsEBeD0eqwa2CS47qrx81+dlF9arbNaMzHdbHqID+r9v
         KTCuApPs032Pj8xzWQVc6pe/H8Wy9/sEC+Erptn5hMyKemOk4bPzYBs4GuVQH8RpM2qx
         TDfLjOAJAeC8qiRtApficzjrJ+K6FmHW4wql59R3Ry39leXhrDEcEisve7ucrTg8tKgN
         w3sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736066; x=1797340866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZaV7idVKqksvrFIErurScX2X8biPosSGWnWy/xw4jGo=;
        b=xi75yrgtKM8XkcwNOYEp5QADggsW0vzIXOjbGF2yVsugcVMLqFE5voS2Me9WpPhBZn
         8ElTcRDzMgSSUqeLlk66lczWCgp/a0eaacfWPBw38QyFjRyXChdplZotyerIWuIVqJ6v
         wnvd3WSBItzGN2n1sP/kBDB+6NPPwlG6tnR3GEHU1TbczthVH/ksREQ+9ljKw59hvF3W
         Laf8eIG4rHnnXX37QIxzZ4WWS42PXZNKMCRYkMCXzWRMsawawJA7phC/Tw3BziGXLmBi
         t/uWsQji/xeucqq5uQqVOtevW7Hg3Eysj/S4l7nVWGpXnJ3ane3ypBK8sGuVi1lG74cL
         V7GA==
X-Forwarded-Encrypted: i=1; AL+hErEwqTHgrGW3hnFLBsgLVB6lS5C7uTG+g9uQ8ngDUbGt8jdhClP2IXdB/j15vdU82+u9boImLn+jsnzE@vger.kernel.org
X-Gm-Message-State: AB4q+uHKF7T/29PADFYypA9re115WkQr/2qxzGM5zbyiIS8Cxn6S9ws0
	N9MnUgmFofY2wyTQm4vnXKpaXs4ROuOyHTCaDDTMRfT1E8UpcimiYcwhUmRlDGNrfVzC7MfmQJ8
	YzXM7kiyZBnIKZ3r2iGy12U7WSR0ACcVLitPx
X-Gm-Gg: AZFdTZdirtrF32hMbSWZC/UR9bW28aVVTpfPwMsAmx+w1xFtE8rAcreX4NnTQG9uK2f
	NsDNHNlaiE0pNJ3c3lYaMMndtWRRXQBdnn/bqPX11XxNf2SKrfzuB1UjLWN79QCspZo4yVkJkp4
	aoZaquhePngZdx9hGmovGTd7LwUKHGuXMkwmAkwULTdqDTdq46Xq10cijaSMJtgRAp67vUhsH6e
	ATg7HP8a/ak7w1B1iOWHpEpy9WDqEpHVnOg9reRwkbPWoT9LaX1q+JWi3k/C91ig3dnfUq3vOjs
	sm60luFZ5AYtTnS41acjkuCbOiCOJyPXtX35pHq5x7v5BAsRKBqUX4UVAmNJz7OZgrBw+ZUHwbk
	HGWzUJQWY6s4gauk491vesPa3Q/CGQki08c0kv+SHCPOp3veE5zy4j4ouKc2J23VvRkYw1AhZAc
	R+jCh/Ce0f4hgTusvCtCcpW1YOlvy4J+lqJrJR7iXoWb/ccl3/58VIhw1Z3nllCVLdzi48oTG6
X-Received: by 2002:a53:ac96:0:b0:67e:9f8e:34d0 with SMTP id
 956f58d0204a3-67f6ecadbc3mr6167656d50.66.1796736066166; Tue, 08 Dec 2026
 05:21:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126105722.188103-1-robimarko@gmail.com> <20261126105722.188103-2-robimarko@gmail.com>
 <axc2glhEoYMZeJUf@zenbook>
In-Reply-To: <axc2glhEoYMZeJUf@zenbook>
From: Robert Marko <robimarko@gmail.com>
Date: Tue, 8 Dec 2026 14:20:54 +0100
X-Gm-Features: Aa3M54qU0VwqggDd8-k6grH9NmimIZohzcDwHDg3DnprQANxcqhtt8foHkEl0q4
Message-ID: <CAOX2RU4ee35sYnh2Xts67w-8RDxu+dRpbqvyWp8O1tFCKSYSBg@mail.gmail.com>
Subject: Re: [PATCH 2/3] soc: qcom: smp2p: kick WCSS after restart when requested
To: Bjorn Andersson <andersson@kernel.org>
Cc: konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, agross@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Ziyang Huang <hzyitc@outlook.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 23:46, Bjorn Andersson <andersson@kernel.org> wrote:
>
> On Thu, Nov 26, 2026 at 11:56:51AM +0100, Robert Marko wrote:
> > From: Ziyang Huang <hzyitc@outlook.com>
> >
> > IPQ8074 and IPQ6018 WCSS need another outbound kick after a remoteproc
> > restart. On IPQ8074, ath11k starts WCSS, stops it for coldboot
> > calibration, and then starts it again. The first start succeeds, but
> > the second times out waiting for the SMP2P ready indication.
> >
> > The first start gets an outbound kick from qcom_smp2p_probe(). The
> > SMP2P driver remains bound across the restart, so this kick is not
> > repeated. WCSS waits for another kick before raising its inbound
> > slave-kernel ready bit.
> >
> > When the SSR ACK feature is negotiated, qcom_smp2p_check_ssr()
> > resets last_value to zero before inbound entries are processed. If
> > slave-kernel is also zero, qcom_smp2p_notify_in() sees no change and
> > skips it. Kick the peer before the unchanged-value check when an
> > inbound entry is zero.
> >
> > Limit this behavior to WCSS links with qcom,wcss-restart-kick. Other
> > SMP2P links do not need a kick for a zero inbound value.
> >
> > Signed-off-by: Ziyang Huang <hzyitc@outlook.com>
> > Co-developed-by: Robert Marko <robimarko@gmail.com>
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
> >  drivers/soc/qcom/smp2p.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/drivers/soc/qcom/smp2p.c b/drivers/soc/qcom/smp2p.c
> > index cf06a49149be..bf11b7d450a4 100644
> > --- a/drivers/soc/qcom/smp2p.c
> > +++ b/drivers/soc/qcom/smp2p.c
> > @@ -128,6 +128,7 @@ struct smp2p_entry {
> >   * @ssr_ack_enabled: SMP2P_FEATURE_SSR_ACK feature is supported and was enabled
> >   * @ssr_ack: current cached state of the local ack bit
> >   * @negotiation_done: whether negotiating finished
> > + * @wcss_restart_kick: kick WCSS when an inbound entry returns to zero
> >   * @local_pid:       processor id of the inbound edge
> >   * @remote_pid:      processor id of the outbound edge
> >   * @ipc_regmap:      regmap for the outbound ipc
> > @@ -151,6 +152,7 @@ struct qcom_smp2p {
> >       bool ssr_ack_enabled;
> >       bool ssr_ack;
> >       bool negotiation_done;
> > +     bool wcss_restart_kick;
> >
> >       unsigned local_pid;
> >       unsigned remote_pid;
> > @@ -341,6 +343,10 @@ static void qcom_smp2p_notify_in(struct qcom_smp2p *smp2p)
> >
> >               trace_smp2p_notify_in(entry, status, val);
> >
> > +             /* Some WCSS firmware needs a kick after restarting. */
> > +             if (smp2p->wcss_restart_kick && val == 0)
> > +                     qcom_smp2p_kick(smp2p);
>
> Won't this kick the remote every time we find an entry with all 0s? Not
> only after a restart?
Yes, the posted check can send a kick on every inbound notification
where an entry is already zero.

>
>
> I did merge another patch a few days back improving the restart flow,
> please take a look to see if this is still needed.

Sadly, after testing, it does not help.

The first WCSS start succeeds. During the second start, the host
receives an SMP2P interrupt and sees slave-kernel change from 0x2 to
0x0.
SSR ACK is enabled, but the inbound flags and cached ACK both remain zero.
SMP2P therefore sends no restart ACK kick, and WCSS times out waiting for ready.

>
> > +
> >               /* No changes of this entry? */
> >               if (!status)
> >                       continue;
> > @@ -681,6 +687,8 @@ static int qcom_smp2p_probe(struct platform_device *pdev)
> >               return -ENOMEM;
> >
> >       smp2p->dev = &pdev->dev;
> > +     smp2p->wcss_restart_kick =
> > +             of_property_read_bool(pdev->dev.of_node, "qcom,wcss-restart-kick");
>
> I'd like to understand if this really is a IPQ-specific thing, or it
> just manifest itself on IPQ. I'd prefer to avoid the added
> condition/complexity if we can...

So far this has been reproduced on IPQ8074 and IPQ6018, I dont know if
others have the same behaviour.

I tested a narrower trigger on IPQ8074 that sends one kick when the
WCSS slave-kernel ready bit falls.
During the second start, slave-kernel changed from 0x2 to 0x0.
The host sent one kick, and the ready bit rose again about 14 ms later.
The second start completed and ath11k registered both WLAN interfaces.

I would also like to fix this in a generic way without more quirks.

Regards,
Robert

>
> Regards,
> Bjorn
>
> >       INIT_LIST_HEAD(&smp2p->inbound);
> >       INIT_LIST_HEAD(&smp2p->outbound);
> >
> > --
> > 2.56.1
> >
