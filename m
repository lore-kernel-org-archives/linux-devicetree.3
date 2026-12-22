Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944098;
	b=xrRJLnTv+N5bYbceVnILKDZtrrVti9Uj/J5IwBWSPNdO0FkU45ydpT/ToTj2zf3EnC5V
	 iwLBI4/7coCB1OS09No1JuChm8n6Fr5oszsVO8ClZf5LuWCV0xl6vMmhORaKs1zVAdx9L
	 l2kv5k9aqyRD1tksBj79iA53tg/ti2udRQRhfX4XvBz3VRz7z+DQZTZrzIM8rwI989KkE
	 bamcgz+qpjkqT6TQkPXz99mBURSTxZmoCdlk8dwwqC9SB/YIJgUVa7ZOWkXSEKo5wrlPD
	 b3hgtbsaTlN/dICtYkI1AMQU4UmOulTE+do4u5qmx5AsKsMvBQR6EYBwUVSj20crFrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
	b=J9MwDoobGsppNkQVdksgILKl/ivA52voAhnuAEgPM4COY93WqI0RpgB+R7ep6v1sGSGY
	 cBy464r2t9tOR6tCQ6qh4rocIXLHvAkBiFnE+134C3Sx4x9BhFP4bQgTsDh+/nds1jX4O
	 45vwbFsbctF4o6roWHJoLhSrFSAmXmM1UcMEEx07NNQvC2aqvxsFpDShVK5DJ55bALBH9
	 52JwFsdsBWox9jK2mmMGYiTo/JNjeIopGGVc0tSqEVOh/qwUlF/UPSYs10h3yuPmOHWCb
	 Rpin9yTQQup4u03ROaD8Eq1U7swPLqcWmkB1r3PnLNqgNZdd6SScp7lQQ2jlaz/9pWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="as/10FvB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B053606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B053606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=as/10FvB
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8ed09eaa3so6699307b3.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:54:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797944097; cv=none;
        d=google.com; s=arc-20260327;
        b=OkWMIBckAVOqmN0xqnbT6y9vUp/ZsJJX0UZmZEBXO8U06O9v+oljPX8LhY2ogFvNc2
         CErIiGg6V4770FkTS9Y5BhqOCja5P7mWbaY5OHHBoXUrTVLS60OcLutp9O7iJGXdW3cb
         K1vyYovZTPHc9WcPELmQmcuCDgOUsr+ZwzN+jH6ZZ2I0VyZRserbYLImdT0qpRklIREf
         VNhX2RD1I5rimkE1RUDy/lSnls2Ul6vq8rIOn5UJC8mJgYhDhvyH2vLFsh8HQbzc7YmR
         2ARKYEOfwOhFsWKBuEXVk7NBJODahVEInx2VS+wX9hgu2RjjTFzGIngh7d/XtSklEORj
         PK7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        fh=zfFrguzOMbAWwET6j3GF883Ve0pEN3NMNonV7f0SbXU=;
        b=eAu879RluughrGUNFj0kLgHJUh7kkl5eXH5kCMBkFI2tZ8I0nc0KY8I2UCvj8wpwIU
         nikoNo4xuKn1jg2ZxuGz+rARBjnPzmbZCvYFnZlyasIvzdEalgAZoWUWqj3oXQkYzESm
         Hd6VsotTQKoE9RFsiZncys2m0Tcau7w1Rw5sODj5W0M67+GrESAxTb32u3S2QUCER8oq
         zYZfsgBLviblgDQA+rJPzXY+6HR0VVoSqpiJYPZaB0bZpLkTwwAGvN6C6QpWvklQCkdA
         KLd/mO8/0W9C3eLqSVRx8EeHlMSCE2rG5mcM7zPfxQ0cQa1EwxVES7+hc+tLJ8PvHLaf
         Rd3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944097; x=1798548897; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=as/10FvB1IfE8ElS59bEVaXJvTbNTf1S9lvSARQV66kNYVaobLfd7Sh5qQoO6MR11P
         V2EEktMFJaisVjNBBPhlGdoJQnq7VZGitDvd44/y4N4jGcvLAREKi7fT9fM/Y3XHBE/b
         pTH1ioKAho/st+PJtVRKcNUzmvUhJRzJC7XlZmzrXkOmtwm6aSJOifVPYH6eP4YSyUjA
         MFc72F73VwKOanuZrqEktHoGSHZwZgGIdID8UzttRDM66uhUmhzPL79RZ0q4R7SCZWpv
         9EvnMvcF3dt3fuD7/08d84ipP9ihFB+27XuN6ECvFI7LQLH2altL7icOPJ1wTvYDu+UA
         yC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944097; x=1798548897;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=m14IZLW1UkZr/lHg0BsPeRIRxPR+F/mYaJKlfTwbhZBJrJYPb6lHW9NSB0UWHkLeiF
         CrFgPQTB/tkXUsRLtoU1ZW1n/6soMi6/W/Fvx65F3YOgnmWeMnAQWienq6HejQul98rp
         Lo4pidT7wp6yUxW8tlotEqr11TzNq8xqrcYUVjajrZf39NbuWbW+q8va3YUCNGIK8Ga5
         9Y61NxkoyX5rZVigGZbfDEo6f8Wi5pvR8IMAsNUw0CaKYZ7ff02U9sctrdXRP+810CDG
         Gx/dOO8jj4zbOP0AJsArIpCX5ElYW9SIQY/+xEhlxMcq+ElaXYDe5zouGBeWEpXOzs8v
         AoVg==
X-Forwarded-Encrypted: i=1; AL+hErEee6NSFT8NsUfC6EFXnqUWaG55IuE3JXhv9aWT6Fda4kcjrwJ8ADyQtgVN64kSfbIByltsgyiZunC7@vger.kernel.org
X-Gm-Message-State: AB4q+uE7H8NKGIAuI7VeZ3NtvRZo+9tQw+eY9zRHUGuHhUwVHngkRg6X
	r0HiHZdE114/2nDFrgxY6JgGNXuwQNX4ZgwICAxFLP5wuznIgH1lrfr80DmMWLlyIOnnKoXDi4o
	t6hCy2qR2uob7nFZCts+1P5g7FUO/U68=
X-Gm-Gg: AZFdTZfE41qDRe8vIZD8KDC0F2qw4+cJ9Jk3CEVc576L6aY3IxpKJqh+ryb08/NHM12
	q59Yb/SEzaOda4GvspeSAMI2RQR4GJZ3RW0ZMHoGybzGAi+XwdJbubdx9+tnCydjjjvAtbwVyHQ
	DfxlRZdQ0o9yFbGaJseiVI9OZ2V+h2KQvbdH02r5oVP+u1HvfASNhcH5v7F+GnJznGJKlOnklwH
	ZTFIWRpskBbTugKhxcRhxX4jzoxZAmDOn9WEVMBA31MNB+OGKDoPFLe/maQZJVgeqx6wB2jd95/
	C7OYuUT4KrPKaGZdrcwIGAnAVrH1YZ8Fsp7X2kkfpFo+yRLReGFPkI7VqFwdXzObjYAeL9q0R0h
	N/oqLqfCUloNrrAfeqjXEzP2/qZ+YntpBFc8puuAJFIoeAg8zVDtqKpPwgs1NyuimTNheD5qEvT
	v7LPDDsLuAbFMl0mhUnnAflaI6QIJD498JZizEq6aOrXrxdudt7joXqjcs7YSPnCEs3HHh/2j1
X-Received: by 2002:a05:690c:a211:20b0:8b8:ff13:ff with SMTP id
 00721157ae682-8b91938381emr4160307b3.44.1797944097243; Tue, 22 Dec 2026
 04:54:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com> <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
 <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com> <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
In-Reply-To: <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
From: Robert Marko <robimarko@gmail.com>
Date: Tue, 22 Dec 2026 13:54:46 +0100
X-Gm-Features: Aa3M54o6L7Tg_WnHDoNclSKv0qXCKsIm3TgMcyEV1fzAxDsrtys2dnOjbjp5_04
Message-ID: <CAOX2RU4YwPFqGmCW+Hh3AS2V71L=PkeWMdmFQZb+LrGqe=JKVA@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org, 
	viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com, 
	broonie@kernel.org, angelogioacchino.delregno@somainline.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 15:39, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 02:52:16PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
> > <dmitry.baryshkov@oss.qualcomm.com> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > > > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > > > <konrad.dybcio@oss.qualcomm.com> wrote:
> > > > >
> > > > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > >
> > > > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > > > domain performance states for CPU frequency scaling.
> > > > > >
> > > > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > > > for SoC-specific OPP selection and array power mux control.
> > > > > >
> > > > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > > > Dybcio.
> > > > > >
> > > > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > > > >
> > > > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > > > ---
> > > > >
> > > > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > > > that?
> > > >
> > > > Hi, I saw the series, it should be possible to use that as a base
> > > > instead, but it's going to need to wait until after Christmas.
> > > > I am worried that it's going to stall again as it's quite a huge patch series.
> > >
> > > I need to take a look at your patches too. Maybe it would be easier to
> > > land yours first.
> >
> > Julius found a decent number of missing things that he fixed, I
> > planned to send it as v2, but then your series was sent, so I paused
> > that.
> > The tree that includes these latest patches is here if you are interested:
> > https://github.com/robimarko/linux/tree/qualcommax-next-20261211
> >
> > It also contains IPQ6018, which was planned to be sent after IPQ8074
> > CPR laid the foundation.
>
> I'd say, please at least proceed with v2 (at least). Mention cpr34h in
> the cover letter and let maintainers decide whether they prefer pulling
> a smaller series or a 70-patch beast (making it to work on several
> generations of the hardware and also for both GPU and CPU has its own
> price). I have a few comments regarding your patches (posting after this
> email).

Ok, I will prepare the v2 with the fixes for your comments and we will
see what happens.

Regards,
Robert
>
> --
> With best wishes
> Dmitry
