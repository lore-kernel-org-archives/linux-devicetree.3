Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856340;
	b=A3dlGS7xIHZrx67RdggtRlw+fBUFjapQAVM6IeW5ad5ffMJgqwvxzqDceRsMa0gbR31d
	 cQFvForA0akK68kuk88l+k0tYrQL8+9B66ZRKTH/hUbD+fsgRFDqKC1QJ/hCCN+kGr/J4
	 NxwSMM9zsvRq8u52nncsPA5W5BLr0E+Lc47GMSUpNHC9s49uUZNiSJZCxaKWsL4ffZmzd
	 ROCECHzVdRMGaWXC6QuPqnskjt52jwj8MWPbGxhQ29Yb/OzmGA1lpS81kDuhlebmaQOgv
	 4VL5ENW7oRtkpFLFHFZaaEa+xXyiCwVm4xwKyXWkUiYth2e6cuhvWOV6Gdx32G+meqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
	b=fF5eCXO+GTcHpjj0o8xv2r+OxUTVJCX3zDeOYzo35HScq7KZU34fiMkX416sIYBi152C
	 WYKwXdBOEbaeNyqdrayZ1hLRktkhjq9OiPVWxUoCPBSeIypIwVdhBMnTEj8EXyomESUJv
	 mkOAB5Qg2EUu9icoVQwRMDmoH64jfGBpWNMdoIHcbVIlRCr8rLNvi7z39YNe7FbXrnnAM
	 99AjotTMUhhP4+HuJfRbK/NXEwDn6VMqJTrrXZLPxWGHvzDeeOkEcgdjatzkV4MHn0JVG
	 hIUTEehtk/JOJODOQAroMQ44bzQ8wCYzA5+AB9dNE4F7CtjODMxy4Kd2+g9jmuMAKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CDE606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CDE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so4492346a12.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797856337; x=1798461137; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=PE8vhsWFThQ+mwsH07adTcp13ScciElt97razWDNXYH6UZfbKHVf9+4RBs8uUiupmc
         n0VCb6gj+8zwrNE7oI8rAFfJWvitQVnxXNq6wBsc8OH29INRsrloEt+spR4fcEbGsTyt
         hRmn2JBny0Mvc+RL0826BxNnxd6zqfmP1nFFi94iaeKxn91wUlTjpw+pN4TRhkggwo56
         6xILoAKQ7/sKJxaDPZDzEmfWkTDrv9oUFn3OFcFqYIPRZkdQsXOpyTE5UnJdn2WSx8ID
         eVTJYBQepCiOXksc4uk8kfPFHdeUQBjEwk2NgCD1nNCf1+HUyezCAXgiy+vUUBsAFIae
         KMYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856337; x=1798461137;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=wfQm9dNw0dDkVhZTLu6M8rmLEc9Qf1B5x0J/8kiz15ZtSZT7MGfwkbxxpb7+uR4S2r
         ZyUTBx2bFMtvOI/7yJ6seztuEg63LcEIhwisejjX7dymZRl+xZ8hZz/SP4facCNogNLQ
         YvoM70rLPzLGxok7Auzfj++TkUuDlABiGw2myDtilrRb5YqknPt1w2a7VDNbiEomPQFg
         wTVjo/+AdWo1VzHurNO0F8Z6hM6olHzOVrGN+UHa3o8FzYPed030xHMr/TZnOiJlOmWF
         ebEHkWez4dxifjHB4ynz41AF7/4NRJFgQheCwV6LO9l2iWvEaLSyCwd6RlFObAL2KOZZ
         auHA==
X-Forwarded-Encrypted: i=1; AL+hErENYpBwY/7Az5cuvOZox0TN3MbtCAplI43UnfNP6FzLqTQsngupIFw+lMDdmqQgaYcoeuY6Uei7NRXb@vger.kernel.org
X-Gm-Message-State: AB4q+uHVVnKYzDFZLh0U1z8ieucQWCftBohoSWqzveBxEUDaiueTKscZ
	fE+wzrX/pAPb+GVm4WuD2FjbpFQfFQ+ZReZapI9co0TPWvQf5ir3y5obC7he4GkAuyk=
X-Gm-Gg: AZFdTZfkChTu3voV8ItZ37os79DkxEdhoDwhV4HDyQLU2z0Ez9fcrsrfFd8C4DNsokA
	/dnF/00NjNtKs3TJqf9J83fZVnnMm/7/U1gnV3v+1wKc2qdxXBP+FfQDBg1xazs1Cul4d/bhd7c
	uqbsuXncM6ZqR6woDB/dCIZQw1kd0nxklnt1U9mH2w9zCFsnDK1CIXa30E8uVPlVdRh8WeaJD3j
	TjWTynLaATda6z8nz04wadXELk8lrAyUHU19/Tb6IvIAtT7zLldgpmaDid3SAPsTiMqdPga1gqu
	WatgJv3uZ9BOGWScqAa8uSkQPWFavjpToxqMy794MXb1stykUsrPwJwTe24wQ9Rio7IpCOHE0YX
	K7o+AG/JLupwRzF1ByZ1TZhr5uJ4EdmnffkrNPvHyaotiEesqzY2Z2/P0X3/VLBEbBpHzNlbKLg
	BUf5LQ+Y0kgKX21V+2R95e+pl44vQwRLxCbHUIo+w79RYvvsx408IGvfc0UrDZGBXStqDRjjwRl
	fAYIZL5q8oMS+X/Y65LUtqfyTsdFtKA40y3VqjWPBp6fQdHsUKjjUk1UHLsrT9AtNxmhrOM9kvt
	hLGabjavNfvwEM6559AxOQ/sgswnkcU7WK0vLdu359AgEJaM8Ov1238s10P3JyexFEPDrC8bwXI
	UfrRzZlUzkyVkhDUO2CM=
X-Received: by 2002:a05:6402:cd8b:10b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6ce613e309cmr2329271a12.4.1797856337215;
        Mon, 21 Dec 2026 04:32:17 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443c77sm1898875a12.18.2026.12.21.04.32.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:16 -0800 (PST)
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
Date: Mon, 21 Dec 2026 13:32:15 +0100
Message-Id: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts=
/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status =3D "disabled";
>>  		};
>> =20
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible =3D "qcom,spmi-clkdiv";
>> +			reg =3D <0x5e00>;
>> +			#clock-cells =3D <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names =3D "xo";
>
> I think we can skip the -names here in bindings
>
>> +			qcom,num-clkdivs =3D <1>;
>
> This should be a hardware fact (# of instances of this block)

Are you suggesting to update the bindings and driver? Both are a
requirement by bindings+driver currently.

(for clock-names I realized that even with status=3Ddisabled the
validation fails, so with bindings as-is even clock-names needs to be
moved to .dts)

Regards
Luca

>
> Konrad


