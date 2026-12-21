Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861149;
	b=LhbsVwPfKYWf6LhLdgi2VYW7PlqeYOkwcABM5hrx3FxeRtG/fakxcoM39T4S69tqd1Qe
	 FUL2s0nBdnpb8x9kXHamb4K2m/123VPVgNN/jc6+7NEXoTK8htGZpXMZG0ikzvLus2MbJ
	 uEYSiZfLjG6FGk0dCN1wX2kJqy1ny3FyNprCNZkZmx/1Fj9Safgk0fyfEcm0p+uyqkBkX
	 6Xw+j0cZFTn9sv6c7arf1Ofnj92mL4//DG0SoirBJ2vgx66KBbovZ08KoQ7abb0KK1R/q
	 e1epAU0Iu280+Q0Le9NPTIXFP10WLnFG5nYxUbaNqSypI1z3lKY6Dn57ZYRdoCcJVKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
	b=vg3s1q0FldQDw8/l58VAGfXYdlN8Vzy6zCxxNYdW5HRgEr7B3kjJleMculTsrCE6Vn5J
	 rsWHyI/CBpl0+NMvhN81/ZMe62QYw8Vs4eRZDgsh6c8ZUYkGyxqkeS/NJ3YcK6pFFzZns
	 ub5tl3Ty0NqLAtXZX4h/xY5PJW7SZewhvfTUFiDIiHNDkj6LzGGj87fDCKEdCHYb4XCO6
	 X0SOh1cpcNvH1xbDBgeIBIm+2fK7ZzUFBFhC/ihfmMMlu9wndCkIvFRE8LvOw5eWnKIY7
	 fy6YYFovNsy07mRdRNSQ/yMEBOrZAtREr2Zrv6m2q3cdm94Y3gO1kzfYigs/efWhLTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B233C606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B233C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f6f6b224so10250767b3.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797861148; cv=none;
        d=google.com; s=arc-20260327;
        b=fayD/tqxVh8wgPuyEFJwjKcqKZaJ4qYC/WJ6Z07Wy5ou7sTUKyHUIQTvkdJEtxZE/a
         Wk9ibzyyM1shoNX2iGIvbgc8lj7VkIIsCk1cP7Pg0kU0382CVjrHHZ9kxnwqjSbZLvJg
         K1ZvP8I2whr7bwATDh/hZkYlVmMBGgigZaJ+AxwNm4EXYQgJVh3g0OMz6U2H5VXN5wEf
         Dqz3TpTNpevlcRUPCsicJjRlGpSf/ZUcopSVMpQx0/6QxGUvy5yORft/747XDRwxlCmD
         G0ZRqCRvjEfTvozUuJTkqs7BWsv/N87WS+92I86S+7Jqij5pRhvKxEv9yKHmkL0WUzzf
         /tww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        fh=Dzc9nrNZ4bDLKMHYEyW3PXLZHHvGM3qxiUsZ06oJ4Nc=;
        b=LJO8JbeyJac2dN/Dv4GtJXYYGRvco1saTZdHK9lhEuJRwuTC6ju0Oi5C0rkbcLKsYE
         rUyfWNkbXjnUliswrXReZlmoIETiI1nsM9NiXXqaFAgDMMV17iugfZkcIuef+YdQHhJj
         pdBMigDopbcq6WynxETiHRv0tsOtOswyyuvgMopi/sYYl2WrGaGEtZZ3fbpMGdDgSsB2
         7DtHUOa9qVVnuS1PdzCHvBm29LF/4Na+9DU3nktfhobIh+2kd3U8DfJUaavECPLSZnQX
         6OHiliHx1Sfg+V0HNDowVvyaYHSwSWcurqMbzOAlNQwpgrUXrDR/6Te0YxkIYYyw0OFg
         +X1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861148; x=1798465948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=wrJ0We9qwbtumqFWjiEk9uKnYacvmmoZiexb3Gak7wJEOqGoJuKIZrPgLVGqBlwI26
         mC6TwRY4MyJpbAX0WOs5a/idz81lSo0TT5Ywk52TVaUFjS/1b4ZPqJCuZ9PZoKTGOA7U
         mlMldps1q/B2Z6OqfWuC+ot+tD/SFQgx+DgVMoZ5xaL7n22XvOMPQM7FkMw4ljKGbh5D
         IZdAEAO5eyK1bvthYUc13/5Hn74XbKGM9K7SgJhS6+h+W7ncr/tU9aETN6MOb7Q7d6Yk
         lcdVD6wzYQCQbR0MV1By9KI6Jq9KoEcjiump3MfQmMFjuGcLeHLepWDe0qUr7LgzIryq
         soLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861148; x=1798465948;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=0lyGCWesA8B8RjJviNzXFRY2u3lNO+TzfCIgs2mM6EsAPDHiE/0nIJmwauluo1h8Z0
         T8KGDJgjRe7zAF08vBaZbC7j2DT2AwsfA8RCfnG1apC6a8urYIDWQddm0M9yd/ZWlUPc
         HwzfJQHUmPeE46LygyfuF+Bplxz3PiphukDy+Anjry0+zhDfJLbLGK/0PCyajEi55Bkr
         F+uucJCPSa6iWcslY58AalxdZymTYb4MXOgGGOpd2aldag0GcypxchtawNeZdmtzVhrM
         wFol5g7UQ15X5WsuSXHnttPR/2h1xkinNREXGk68d7WztES5kaxGb/73iKKW2AvXLfsB
         ShEA==
X-Forwarded-Encrypted: i=1; AL+hErE5n083/Dlu+h2PZJw8pIrUhEJosp8oEF69i75+fAuIzgMJ4MR1d4jzUANDJ8YiBwSwP//gZTyo31LU@vger.kernel.org
X-Gm-Message-State: AB4q+uERCTyBbaigSKR/ZXVXHl6u9OpCL1BIKmJvAiCJzF7l2LZlcFWs
	QWqOoEgnylM8puyshGtpSmXwH2WnJ88sKtRY/zavKIeVSCg8am+8imOYtU3PlGO76C7bp5zkix4
	Yw/0f/5dMq0oWsErNiVl/fWf5pZJS8Ks=
X-Gm-Gg: AZFdTZdTIYzWgusTPFhW/pdrWhR/VmWWWiszErcv78B8V8NMCCjkDyyEO6GneKNzR5x
	/3xVNWMvYYyiBQUIfbmqqn84GyoUXdeHb/K2KMy9HV2z+b6ywgf1X2IVvJjwPG8vIUVUjsPSpJx
	/YYmTkubG0jGQdTqTaHYWW91xFIKpyihwhU1NqW73asC5lJdEKoKRezYB/UXyRuuqWlRAYbHGqs
	BKTFrkQGQONQT35R3PKDG7IRoSoz9zDxGVvLJqdrUNLYZOscjnTPM5lTmp0qBIlb8pCGUqZ8VWa
	bNL1WNOkuuRYbUL0l+bFlGmJSz04CCCrOnEl+YuXCgX1Xw9JoKEQBXF/vZdPGqpKEV/Adj05vBG
	EAU/P553NXzstycxPqGIG4wYvRjZGweYQud90x+Y2ngQIgwbVpq2px9ZMCjxO4O1V09Ssnpe/1N
	14C5fNMcz0CNnrOqOwWr0mX4fFfcEwO4eiZwOTguX+e7FKYWm5kfLGnJ9v7x3JqCkq2HyEz7vK
X-Received: by 2002:a05:690c:30a:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b90d6f7ce8mr2838557b3.100.1797861147351; Mon, 21 Dec 2026
 05:52:27 -0800 (PST)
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
In-Reply-To: <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 14:52:16 +0100
X-Gm-Features: Aa3M54oSNtvlnQo683I2HbcbQXHe654dO8a_Sn67ZRFo7FFEWY1cWAGXznYTgII
Message-ID: <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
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

On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> > >
> > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > >
> > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > domain performance states for CPU frequency scaling.
> > > >
> > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > for SoC-specific OPP selection and array power mux control.
> > > >
> > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > Dybcio.
> > > >
> > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > >
> > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > ---
> > >
> > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > that?
> >
> > Hi, I saw the series, it should be possible to use that as a base
> > instead, but it's going to need to wait until after Christmas.
> > I am worried that it's going to stall again as it's quite a huge patch series.
>
> I need to take a look at your patches too. Maybe it would be easier to
> land yours first.

Julius found a decent number of missing things that he fixed, I
planned to send it as v2, but then your series was sent, so I paused
that.
The tree that includes these latest patches is here if you are interested:
https://github.com/robimarko/linux/tree/qualcommax-next-20261211

It also contains IPQ6018, which was planned to be sent after IPQ8074
CPR laid the foundation.

Regards,
Robert

>
> >
> > Regards,
> > Robert
> > >
> > > https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
> > >
> > > Konrad
>
> --
> With best wishes
> Dmitry
