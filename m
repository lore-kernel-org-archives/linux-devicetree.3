Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419388;
	b=HPMUkv9dgu5xdD1PhViQpV8rVlBgFW+89AXA1nhf8CH+TH3zYBxc5j2LkG+C+C555/Up
	 QBYNgNxwfHIZAymtEf45MpjdeHNJ2I9EwlHg2LFhfuITH5YFl54tO04YNEZ7nfLGk6kBZ
	 Ljih3LO+nUWoaS6gflHKzYvevCzp2egrZMwrCDbEloZs5FouzbGOYm6R4cCKj6ax6Dsju
	 YNeb+v3P+zwy+JOQ9W+vVV0d8S11MGb2Rix8MD83l43Ov8LcOPBFE69eQ5CxNqZ8u7qp0
	 XMo2zzCYW9fOTHkH1NVLAjuSq1tUzCc4D73XbSeYxgK9T7xVKC73LdSzEIM0iGRlvow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
	b=EvqKuFIBNPmU3prD9AwpZHM3nwlcTu4TXzOvKXDsHEuh+VfNAvFHTxSaOGKkIkJ4sSQM
	 pc4C70qRw+Y2bDtFnR+UjVm2gRPCRwN1ykl5GQbUo6oEPjybNHAjLJXr67ABkCIxA7kPh
	 muTr7wMVhLLv+63mCEUSFfm5tQ/vsaRtg13iOe3UaFDntX+0v+Vd1uwWBMjtR716hCqBL
	 BooDqQePup0K7KEwGgcQQ8XMfjfVkEELiymxPJBkDtUVVmJABTHK5vOasuSQrq9IbFPaP
	 g+gc+E5pM43T7nfCA3r1LPlJxrOZ54+zT//2iNevYw9+2j6p8X+gobIwTj+UZaaBLrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=W5Hyfeb6;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0B6606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=W5Hyfeb6
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5588e01920so383504266b.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797419385; x=1798024185; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
        b=W5Hyfeb6oJDb6OmG5Zj35nKdDN9OSBWD3ZDvp4u269mVd8zgHjRsy7wuMzOw8PP7H7
         6ce6qEBgcaqhvAGBMEd8OTOrmC9TV4zWWn68CdMYjZSTfIJfHzbubrpxX2+bFHaHfAfd
         sSPEcv5WJDSwbeQk5TkPAXAKvBUyWfdv06+DllNOI7FSWQ+68NIqeoUfZD8C1h0gBC4L
         Mondw9Rw3nGTEvscSmrwKja5+M9lC3qNzdQwtg4/07ntMSfbKijOq/NqyfQ4GOtHqmeM
         JJ9tEDH0En/i1PtoPDh3GLOcdK9WAHRo5u5vbfY+Dq6KbZuwLkdIDhipIPMwPM+JneEb
         cEEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419385; x=1798024185;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
        b=j3BcAbeP5rEPf8YoXN2L6Dp8J6pRqGFb/sBcSFgdQfzq+7FcugEsyyenSqLt/HGIOM
         mf1ljjBO/jcmULoydNuB+/d4IjcunBfGc6+ypshh+wCfT8Irmm+dRoNKO4LtAlvjsAOc
         m4bLATyNcEhytXNhfQLjoo8VDrkrr7RW9Dch47hHO3x/t9W6negJNG+Incx/QwhQ4ECy
         W/FIX8fVo9UsEeOn7JTt0/yByHWRI3mgBwJDsGZmFA1v3yE9U+FMe2nhkP0d4Bv8qT6p
         moxjfQ181aZ1nwTpCVwsh0O81DTs6wH/pwBrmlA7i8ANKu3S7e00VgJWS9O4dXxV/jRK
         44gw==
X-Forwarded-Encrypted: i=1; AL+hErGPbbWteOej+DoJuAgxzJWHdvjdv3TREc8xiNLP4pYEdEvO2g+FPXZ0j2tNZIv8BlQToF4cMkmRLCLj@vger.kernel.org
X-Gm-Message-State: AB4q+uFKmHydTkJZU/f4g7eLuGuMD4d0amiKarum+u7HAM8gptVS9CbN
	FI+wD+aoQB0OO3i7eh66ZNS5WN8kprp241Tx2k8W+1NkyoK+J52UG0bDVE7ylKO3uDQ=
X-Gm-Gg: AZFdTZdD1n2GLg6XR64BD8Dx2qm8dtA5VrrE0VU7rHki7t2AzxTJJgonbZsYTxS3sa/
	GK6qB3/+eNQE0Kuw6cIMG0rDitb0exPN88iNkpzx0ZFpVfo6PuOJ+IBlJ7KY8f83tXBLnUsGgFZ
	QWQ94eki5d5/skhfYgS6e0qRUPHJeGxC3n+OCnX8MI4JAAvzMG065Nvz9g5o4Ivn0KTqBuqAVQ2
	1MeHfTtwXoMgNYIqL/+76FaU0U48eVPz5yru6Y2y4R+JOrUNPFyCEU31rllR5xX5QQj3/VKc2Xs
	YwPSRqDhvbbvYw7DMZc/hgkSwKY4tB1ywDQYjv8gF3y3LC8xjS6JYxRxpLv9T5932N3bKS8j8RE
	VHkQSuDOtfoMhs5/oOpE3O/r6g/QVhyCY6HvLDOfHrD/jFhzNwmEiTJYlM42eUJQmYGixB8T3cj
	8SLo/JDCwuSdE32VvyKniN6cKEuoFsAt7N8sLq5KKf6q8WJcuu+7/fCkPGBHCLjl87nKNddU8f3
	v6w4n2JCGQSpkjTmOc3do6Yl4DZXX7g7UEdfmwwvJMMJmj3/z3Ml049wJUkm/2cra4w+Z0wYCR3
	Upm7Zjk8KcQ1XpJy+dZKJqI4ayRnlk8lqu6royNcaI4r0Zh4iAvIK+5ctelxkK/yexV4rn71nFW
	J8QaOcbzY5w2PoXQqb5U=
X-Received: by 2002:a17:907:c715:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c5674ea2305mr146750266b.17.1797419384858;
        Wed, 16 Dec 2026 03:09:44 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68586366b.49.2026.12.16.03.09.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:09:44 -0800 (PST)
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
Date: Wed, 16 Dec 2026 12:09:43 +0100
Message-Id: <DNM3ZTR3HK9G.3SRKJ78R2HWI2@fairphone.com>
Cc: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Joerg
 Roedel (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com> <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com> <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>

On Wed Dec 16, 2026 at 11:33 AM CET, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>=20
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>> > On 12/16/26 10:03 AM, Luca Weiss wrote:
>> >> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>> >>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>> >>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>> >>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>> >>>>>
>> >>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by displa=
y, GPU,
>> >>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SM=
MU v1
>> >
>> > [...]
>> >
>> >
>> >>>> @Dmitry: I still need to try your suggestion... didn't have much ti=
me
>> >>>> for this platform lately :(
>> >>>
>> >>> Quick self-update: tried with this diff that I made a while ago and =
it
>> >>> works much much better! When starting up kmscube there's still a han=
g
>> >>> but after it works.
>> >>=20
>> >> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
=3D
>> >> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> >> that's the parent) is what's making it work (with that initial hang, =
but
>> >> still)!
>> >>=20
>> >> Dmitry, any clue what a proper fix would be?
>> >
>> > oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
>> > gdsc vote on that (also on a4xx, but not on a5xx onwards)
>>=20
>> gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
>> Dmitry's patches, so it should already be on when required.
>>=20
>> And oxilicx has set the parent to oxili(gx), so that one should also be
>> on then.
>>=20
>> Then I'm thinking about gdsc flags but I don't see any reference in
>> downstream to any flag that should be different. I think I've seen
>> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
>> sure...
>
> Could you please try the following patch? If it fixes an issue for you,
> I'll include it in v2.
>
> From 41b43ccdd678687cd10a773c1c929c002fb1744f Mon Sep 17 00:00:00 2001
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Date: Wed, 16 Dec 2026 06:37:05 +0200
> Subject: [PATCH] clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC a=
t
>  probe
>
> On msm8974 the GPU never initialises: the first hw_init already times
> out waiting for the ringbuffer to drain ("rptr/wptr =3D F8/12") and fails
> with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
> fail the same way.
>
> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off. The core does not run from that state; it needs GX to have been
> collapsed once. Downstream gets this as a side effect: KGSL drops both
> rails at the end of its one-time init, before the first real start.
> Upstream used to get it from genpd powering off unused domains at late
> init, but since that was deferred to ->sync_state(), genpd keeps GX on,
> and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.
>
> Collapse OXILICX and GX at probe, before the GDSCs are registered, so
> that the first GPU power-up starts from a power-collapsed GX. MSM8226
> has no GX GDSC and is left alone.

Yes, this really seems to work for me!!

No GDSC hack needed anymore, so GPU works at all, and there's no initial
GPU hang every time kmscube is started.

Also tried now to start Phosh UI and it works nicely :)

Regards
Luca

>
> Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until la=
te_initcall_sync")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8=
974.c
> index f2e802cf6afc..c6aa7da577d7 100644
> --- a/drivers/clk/qcom/mmcc-msm8974.c
> +++ b/drivers/clk/qcom/mmcc-msm8974.c
> @@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
>  	cpp_clk_src.freq_tbl =3D ftbl_camss_vfe_cpp_clk_msm8226;
>  }
> =20
> +#define GDSC_PWR_ON		BIT(31)
> +#define GDSC_SW_COLLAPSE	BIT(0)
> +
> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap=
 *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPS=
E);
> +	ret =3D regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
> +}
> +
>  static int mmcc_msm8974_probe(struct platform_device *pdev)
>  {
>  	struct regmap *regmap;
> @@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_devi=
ce *pdev)
>  	if (desc =3D=3D &mmcc_msm8974_desc) {
>  		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
>  		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
> +
> +		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
>  	} else {
>  		msm8226_clock_override();
>  	}


