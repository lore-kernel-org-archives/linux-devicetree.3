Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797465168;
	b=2o1WZIOl9FPiYlCAIssc3IiJkKeOImpxGTxg2QaQcu534CYOHhNBTIoT13I29uWv+yew
	 SJMHpgntE38QViH5jSJAHq9UZsKztvezp5EbRfw18N86yog+ZHuD9moq5Xt3ez3ZGV4gI
	 4Nuw7gZcllbUv7h9g7myZqPRIhkFyvWDLsStbG/zuB1P+CdosbH8VHmiAmEti/yZwYfTy
	 FwE9QnH+SfO0M/XffSQmWVGoLtjRDsJ7MtGNGO5hbHaIn5PNXWKctdCNjrxH622EKvIba
	 bw/lxlLFKnbxE3fI00m2m2qoQLLwoT/Uy2nwUoW4PkJsKxF3XPgbDAh9GbcLDDm21fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
	b=JW5IGKiuBD1SA7uqFzGSpAJ8i2YfYmaK9UdZej6Cgoll0zn/Y4/K5KOFjVNyMcmNistA
	 PtpPJqL23DMSa3+TfFlzTB5s7/ZdVDkNYK19lCi5FXjh8gv+Uc4ckaft+GCrgn9eLcH5o
	 hYrfhKHXXqZe1KK+HiFmt/xQI9yJ3P7g4UlXeQDMFamLGQLlH20AE/hpX/0PVuGScM17M
	 CUV7sZjdki1GeSYqlnlKpuJxSnw0+XhhEJX7JLPUdwE1ksQzcnJ9KIp/Vu2kpGihKbedG
	 wAmffWJbSj+YyXk9tRGUmStfRmsTWSymJg+pmdpILO6FOLRZn4kF4syOC6FditudV8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yncf+1YR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5CB606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 23:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yncf+1YR
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56030093250so3085041cf.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:52:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797465167; cv=none;
        d=google.com; s=arc-20260327;
        b=F+frKKDvWmnYwWmwgtYAqiDsltscTyEafSoeC40mRE7D3NxhRhiW/GbXo3s2pCowUh
         VDMYMHoev8ddtl9UkaJH751cjf+W916vBKykwR2kVy4F8L4PVMyeCmOigzHm+c0KzMaQ
         LVvAtVUi0VzaO+1B9AwnjIDxm9HehDyshHY42QT9ZtnprS0m/LXQq1c1udq25Ji0va1h
         s2TO/YyWzaxBcaaszv3r7LJjlL2B3gODnqTMV+ZvXpx1SsvxW9m7qbvobcBiGnBaLwDg
         kVOwcc3M8rKlsn5JNmF6Ctbbz3kC4e6fUBvPCnQYV2sPcouRvVRxzTo2t/RFintTQBuT
         Ol2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        fh=guGEj5t5oiAN22241x1Mln264/ogokfTPpVZdPt0VXg=;
        b=iaWGi9i/X/S0DfYW02fyAKYNugzWCwWHQZDmg9J0FAsFQkbzicFg0BZ9qBeoMiiDh/
         lErXYnWd5ZicDud9SybalnGM5qlr01aZnK3lsZwVoTHtG3CZ6H/dNFaTKn5piNZ/Pk8z
         mWqZfTMJ/l1Hhrqd6cjGWum1/23Bt2iX/9e46p4HP41b3V/ny2Z8/sIQVKsAkQsFGsWR
         QQBrPHfpXqN1Ba//B4BplHI0TVUYiHd2wC6d/hSb0P1STcAOIpJwVh67/oHwl2539hcZ
         UlUn3lgXJzF94N0CQO+DUy2PnxLMDcq4TI4aeqNndd+nA9RYh+5r/DO0KkCl7SJ9kD6B
         hAfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465167; x=1798069967; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        b=Yncf+1YR56HchIPWWc+yXX4tC0Vq4sIr2TcRhTFOAz5F+j05SogWyD49wR0kZVk0WE
         +IoRvCFkOqFXOCvOpdP1c2WN7Dylq5ZJfTp+M8qFXKG434iBQ6TxWjrg2V/4IqTeOct1
         n443wsJFKSqUD86RL+scqBsK2y3tplkFhE0ZOlF2z0A+Wxhf6qs6RyqlA8YsnJd9MsYv
         7+TP7EpcuVvbZtoQv7sSkJENV973kNlssRXyL3cphK3q9YTlXOWarRBDUUhOtluFl4ro
         p15tU138aJM5LKj83cqRZRK6KgCz9vunhaXDNfqJSY3EAH7HnMQDXuQl6HSz5IC63a7n
         9x2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465167; x=1798069967;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        b=PjbuwVxFpMga16lr14m6PKWVqOqD+J43xSMJbtJyJ9/tzd6+6uJ4eQ86PmQ9wgsP8M
         bjch9vSQUPM8HwPB4QmtodWnw2GbX0KAzSlvo3F4MAKboYc1UxTyY2CwpytEMEsRmnAe
         YFB8TK4yKw27Te6sWpmT0AEk5wzVl3u0ctiVJ4m29zYn80BDEOfpq44t5Mbmab2hnB7t
         MxNIHeJZqreIhXWfuvliPICAOyaS4Xf/Hdf9bj88jbyMLrb+AKTGhwb3j9UgtoUMoJOm
         8cWoFYRSenGHFTYNi2KdTRInu8l6apuYELw4J6HUjRwggJDHfpmda1eaguPxlnnDmCTQ
         kfnA==
X-Forwarded-Encrypted: i=1; AL+hErH2cRNFby9Q4A8aL4ZVnAw0F9f8IVy5ze53JQ9zZwMYpJh5D6CTW0FPzDS3AMIGsFZ7SprTiO0nDgPc@vger.kernel.org
X-Gm-Message-State: AB4q+uFnd+EW+bSohI2XCKl8qWeej6GeuhXG6fnReabWMEkEr4nfzlbc
	VG0oHtBlbxPJjzamvxU7QQOkQP6BHO71tu09na13xnuqM1DfmImXT1gIVS9YBfXov3mM4F/oR1b
	Kw+DEhTjiMXEI4lEJBqmz8NBA8HwFYAU=
X-Gm-Gg: AZFdTZe+vLlBFYfZFPYexOteduqH36i3dGd/VE56YyKGofwwedFm1mox5Vn07+of7eC
	/AdEom7DQjkl2GBlrMdaY1/8QjWXGrtFJjkK6iSDnFmznFwc4UNaKYBHrc8xs1u5iGOzvathZgP
	GZOIbt46z9iRdeQCIn+8Y18bHVauoPCuiYV6pHkQXIbgNg8ybi+vx29X3X5FzvKLnRFjfwvmdqA
	p9tFzvFMd6LvyKLjjdsgx1tqzDUzzFKfUkQIykW1iOey5xjoH7gflH8Zs7PkxE8U9uOmu8cXEEr
	fWps2WRkP9y4JQIAVcdrMdN2Xf+Zaw4cW2h+6z6ijXW//Rmd0q4sVI88J2DvXCcWo7h7ykrucFY
	WxPqUdypwv6ZzPuvyn9X877V3p0Mom78C6Zkq55qVkx7XI+ZuWFMeeTBOnhrmuAodvZZTQ39j5Y
	rwO2TJFRTTtoPaTAk+XEs=
X-Received: by 2002:a05:620a:269a:b0:93f:3120:6c6d with SMTP id
 af79cd13be357-94d466b93e6mr846316985a.35.1797465166845; Wed, 16 Dec 2026
 15:52:46 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:52:46 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:52:44 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
 <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com> <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:52:46 -0800
X-Gm-Features: Aa3M54ph4PL6Un4VzXu7Cux3OLwlHQMVGZUkJ9yR7ehUVTpvVBy4DMPtsJTFyGY
Message-ID: <CALemegE__WXYc43BjS-cEVxsfDnDEHdp9dxU+uiD5LrOShj_rA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 03:43:50PM +0100, Konrad Dybcio wrote:
> On 12/7/26 12:07 AM, Lorenzo Golluscio via B4 Relay wrote:
> > +&tlmm {
> > +	gpio-reserved-ranges = <36 4>, <74 1>;
>
> Do we know what they correspond do? It's commongly NFC eSE, FP
> scanner etc. If you do, please add a comment like the one in
> glymur-crd.dtsi
>
> Otherwise this looks good in general

Hi Konrad,

Thanks for the review!

The stock devcfg image maps the eSE SPI device to QUP1 SE1 (GPIOs
36-39) and explicitly identifies GPIO 74 as nfc_secure_io, matching
Melody's findings in the original SM8750 MTP/QRD discussion [1]. The
tablet has no built-in NFC, so the stock firmware retains the standard
SM8750 NFC eSE GPIO reservations.

I've documented both ranges in v3.

Thanks,
Lorenzo

[1] https://lore.kernel.org/linux-arm-msm/f353a230-b9ab-4c25-846b-6e5f0e404ca0@quicinc.com/
