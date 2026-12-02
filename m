Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219664;
	b=bRBrq46I9ICMlFc2qXJsqS0X80rshLPOo7kpYGHgOs8LmF9ROmNFMZLKmBou1hnsBZSa
	 Htugg1ZQiJyx4g4h7YWiXfwZu+GGbQ1KV6P/7uJ5r7G5k8F8VD8wMSvWhQ4fpCSdYaeGM
	 4TdYvWNztaK734lYR4zl1VI5wGD+XHIM3V/YEdTJyYwVTBMJWndf6SZbui2ScaQ9Dhj02
	 73CmD3XfVE0c4RlddQnBoAKsvK4Yu1kRWXfwMvDPG9zNmP3/JMoNn7IitpDX0ipmMQ8RB
	 lYOe3progR5MTchoAm6/CpxU8vgeIKNBy887s+QHknv1Okw3/Ej+yvS1ypabPrNLv1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
	b=vSpLgPK/3EP22Yz5qEBFccVObuphxWqtqJo7EMJaAjed5W8gmOMnEhvRN/T2AxFVcINv
	 zgxSchI9BYEeh4kvv9dv6+vpyVzAn6t6VG7HqYZFijP0cOkwz20cuO7wVjOVr3em402ht
	 W0g/BI+YchpvF+q9I945B7EVLi7q33byEl4W3qKfdHdTP5PF4HGzd1ZNYAGFswLTRJfUg
	 RXDBnAW/xxEUKElWDU25NNzkcmgXiq2rdGqZryMGVzWJy2Ee+z8NtHXgn5MezPuXgh+at
	 5jx2jbLIUWt5HME38mQqCsgchpu8+01TLcmx8QiyfSVhe57e3dgR3NdY+bBKG6okP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="QOh/CYFB";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B31A606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B31A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=QOh/CYFB
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51373ae637so1074337266b.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796219662; x=1796824462; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=QOh/CYFBuRasUflpVnmCi2qLJOF22DMHaiBshy4tLlTVaPN+BujfTDQgA92mQ+SyqY
         Lkxmf5Vh0RsFvqscjMRseg1XPqg6fjwjWq/Hubwdtd8kyiEcgQwXCvOKN+uynOK3xm5K
         hroSR58IJKf1TZxH38kcLZ9RJQYG5KdkknqNAtvzifPS9dycKVtsH5HxLO7WZFKDceKO
         8oJxpS8V+o1cjpb7nex0sP1yhLtJhca+z7DpEtj6L9AylYyEKTvPeBg8YNgBAourotpH
         KQFMfHrUsn3nIypa879Slbv85E6uZn6zuYw1bpuCSQPQiN9c9iYFWJpo0ZNBcpRY+yAf
         1Ruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219662; x=1796824462;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=Y89jdU8N4h3+Rt4Av8/MTv9Cmwl6Dhn1PvN6WBbFWDTK3YYi2IMouQYSUz0apz38xO
         DetHwXh3GOn5V68WhW68wLViefBiJMYc8ZLv/YedRGjM8GiGOVuQTcirotnOoEtfb1Wg
         s4rweNHFtyFthUgqj0foJbkTMEXwjR8MASuc0NEjkfMZPxkOOzdhDRJ7yW05Z/pucWNF
         dsJ6dudJQc5hpNStd8nwz2DVu+1Oud5pV54UBip0tW/5g7Ni4lmI/gv+t/mHy5w/NZFV
         PFA35mgDBtzCCE6igF1QhchK0LOIOB+/3xygKYU1OVP51Li29FFzU1DfipDVG1Z8oSRs
         nW/A==
X-Forwarded-Encrypted: i=1; AL+hErHYkBWRCq/j8q7SzWlIohaWPlcP7PwcANYfQnrTS1OjzktrPm6G8Cp8l+a2VqOflipNTWiWh+Ctvsrn@vger.kernel.org
X-Gm-Message-State: APuU4Z+ujDttcJcqTyBH751FLUhunsuM7k+QlMLQDZmo3r9MVCXQNtYI
	dp9NQvvLeM5Al+VSRnL3xzicwin8U4pnHoXtMBEZSjjHUO72vdJlR//g4ESaL+jlXrw=
X-Gm-Gg: AZFdTZcM7m4YcTPTCQq+wIVE1URasFGQQQQDECPWoOiuuO6RbDvhTXytBrvhHA/y4S9
	WenG9JyhLJYk06gWPiUJR/22T80d4SeUYLZlVoE9VjwiG7Sa9JZD3qbjJepUL0jCgkt6xc5ENP5
	leukK62IosilBXHNvmqVq1yj9f6jYwDtHjPC+3Zff4GAwXtIOmhlJ2dYfhdSr7Nc0ggSmMw8q/L
	+ux67mwhaN3Gr524A9c4rHbAbow3AdFfqiLhbft2pbvxUTaeHINZf9W2SK7ZF2XIzp7y6rEh+0G
	4UZXelgaI835cMsuJ3q33qcynQYPhhf04OpQvSkMjmz5S7LXDYFnUGb09RW+Z4STtaWTq3hqCP9
	vT2vpCu+DBegyi/MOA+dbsnTDiRSEjrd+ZnUehgXsZYMrl93UA4/WBgAPfMzWyr6pA0T96iNIBt
	N7Ke0JOWhz5yAbTihO56h/pW8HiYC2HQWWnoyRbyC51TtlbJhRNd7gomsc3nbLolZbM34suDygT
	Cung58vgMxxIDTFkXIjTbNkPhzQg6djP++r5Kr5zeEAnuK5BkdELNx+w+u97QuwcuO2FKzvPtzw
	OLApHszVF4GmC7WF9x0LA8kuvp52XX9PiQ==
X-Received: by 2002:a17:906:b18b:b0:c42:4750:8d33 with SMTP id a640c23a62f3a-c513a9abf0dmr2547243466b.28.1796219661873;
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
Received: from localhost ([185.104.138.186])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b190esm160686987b3.18.2026.12.02.05.54.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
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
Date: Wed, 02 Dec 2026 14:53:55 +0100
Message-Id: <DNAAPX3EDXIR.Q7P93NE9DLP0@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-remoteproc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the
 WCNSS remoteproc
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: <arapaille@atlr-engineering.com>, "Bjorn Andersson"
 <andersson@kernel.org>, "Mathieu Poirier" <mathieu.poirier@linaro.org>,
 "Val Packett" <val@packett.cool>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>,
 "Abel Vesa" <abelvesa@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Luca Weiss" <luca@lucaweiss.eu>, "Alexandre
 Messier" <alex@me.ssier.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>

Hi Alexandre,

On Wed Dec 2, 2026 at 2:49 PM CET, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
>
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
>
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.

Thanks for looking into this and sending the patch!

> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc n=
ode")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>

Actually originally suggested by Alexandre Messier in
https://github.com/msm8974-mainline/linux/pull/12#discussion_r1527896241
:)

Regards
Luca

> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index f300de74c47d..240e92a8618b 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -766,7 +766,7 @@ rng@f9bff000 {
>  		};
> =20
>  		pronto: remoteproc@fb204000 {
> -			compatible =3D "qcom,pronto-v2-pil", "qcom,pronto";
> +			compatible =3D "qcom,pronto-v1-pil", "qcom,pronto";
>  			reg =3D <0xfb204000 0x2000>, <0xfb202000 0x1000>, <0xfb21b000 0x3000>=
;
>  			reg-names =3D "ccu", "dxe", "pmu";
> =20


