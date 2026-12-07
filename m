Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634759;
	b=BMs9Xq9idQtFEaRcnyh5ZQRe6+pRzIBY34yOzeAlfHc003kowxhCFDrEI4kC63nBK3ji
	 aX2VBPASedx/0wb/oYcLjwzfuAAXLxTE27g3SSg/8/EaAn66itbPnHs8REXG5J427rinc
	 1hUDcaJWfdyudYXKOzwJoS9aIudgNry7N7M9NWpBX9ZCzcoxIq0J0pymVO1ONdjQE8i8a
	 i0z619tF4EsYhUU87/zdVD8dIjJIrr4oPSU2DVerb+9+ZQT8YsvSRibkL6iHCo7+A9mLe
	 Ju9HkfPPeorWMSc5NfCov2/9DlpMTGOe86dLBdotdnsCFZox5E/xONurLxMQJzYxiSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
	b=XCTNnMvL3ksIWGcL9DL8dxAKYzF5UxUkgRLCbPksHkiu3xz8Rix0SEIzgfAf5VbrO0D0
	 rR0dmoW7EApPADKkEKRAbcAcKTPhZ++hS+4mQ0gZ32c+vpuItrZiFBqth/qAbvU7NQVQS
	 GkXQQYrTYcwr9R7nKvLMtCjXEbeSu9mrF/sVOm5lZkoHOcIVSn0SY/pFAmq11BZkJkB6H
	 onxO+W6szBGE0nhe7r34nPBqiuZiJEge5jxk5TTYirXlAmE2q7YjZEcR8M7MfVRppZqaB
	 nJIEU2UgMHAvdrPGJSKinmusk5N+t8ekLGjBL9cG19L8qPsMPskR/M5XwFkaSCS9K7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BD7606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BD7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PP0CrEAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3Is5L5q
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kDop3656199
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 09:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=; b=PP0CrEAS15bOW48c
	m5eoDE8o2UQvuRsu+amn4x5pzdttq7KGCC3mCk8IUjhzSH1HJB0lwBu4Z8bbNQjC
	9rNXxxtngwWEvF7b64mgsZfYX/D5UkDeqRA1zNdoPF8XgnkvkDsiq0NDvAew52N/
	WnUFPKwUxmIhtMNbj4a5CByOB2486fMlaKURFq9iCdINChwzEw7YY5iU9Vka3Ctq
	TjKTvnSVXonhXlfdgyWDDsDG2o5EkBiM937ur3B43MPq2oElMCTYJUpnvCOnhDTf
	yHdL0O22iQ8H1FrwmBPD3OIjhQtoY1zbMMdI1UmQJ/CC08Q2sbupA61KEpf67/fi
	ZiXv3Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxttx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:12:37 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd642509so83260776d6.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:12:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634757; cv=none;
        d=google.com; s=arc-20260327;
        b=CMNU86PEymlX967fbFyL3Mdxu5u2GgAxUrg7jYwG0xKelM0mSthh8wQhJhzHbQ/XlV
         qpwoFHYFH7G5es2Tyy1TYwfTg0ZG07RkspIs2Ny6Ln227iYo/EjX9nqYnJiRyWGCpxpC
         UUSOMtoCpkt21gf9UDnn3HGcyWQbwROiF2CxN0/adwrtGlRBMLYgKWmyqiURVBLASKhh
         oEa+TiF7/Kb0MENR2stHbVe7hm40Q9gDb2o6UtOleZttaCZ1AB49cl4e9ZeIE8ywFEeT
         kzB/lc59+Y5l1NbhVHey1AIsek6qJeZUTm0km6hs4gQVu7x5u0BLVjvI76PBt/ZC7qVc
         j6RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        fh=rqzrkVdtY2SuuPoyfvy3qmPE9Lj3hHwtFmfKCoV3z8w=;
        b=YYkp4dF6VNugAIMU7o38xzDPlWgUC0htDFfKMoaHTtAhmuWao4V49erGgSMlWn1zLz
         ZbG7++g3ROz3v1fv3j8IN3sm14hlL1ZOhQTEY6zTp1rG9CnpD+2t8G1vr64VdcXtQBej
         XBZj69+2EqQil8pXmNWagxZy6Rv8Q1IIDxcYj5YFOyhV75WrT5cWCoKMZl9kL9Eb16fE
         7z8xyqe+pBZyOsB/dT99N8VB98QToW6vMO7v8lHO3nfYEcFBrHZgKKdXUIDj3WcrNC5h
         zeJO8648b1oCNz8/u6LhbFIaLuFMjdk6Wtmblo4WFq+q+3QQZR970EitEtkuUeP+iji/
         Bh4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634757; x=1797239557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=X3Is5L5q4fb+EIOMPoX81dzs8HZk/Vir81CIv51dl/PDkuJmbEkJMIVpjFy+9841Qt
         lDg/y/8M/Mk4sN1wcfQux44v+U09HxMWlgf/6HK6z1qFmWQUBim+btwzcXW+7qD8k9+C
         j1psigykaLCnWWsEdL2zYoM6YardBzbWH1jTUNczvfUvDg68p2BrkMWt+Byi70+ciAty
         CZZKmomEF0DOfQ84x/0JaR1esoPoG3yl/BU1KAfwtZ0WjrEApMTHTQ8aNmrD8XdSNTIA
         kf8uH4360DEMdsrTjj99UXAkh8dKU0KizJNfszlch9qlJL+0wXqtQcNgSDQVvMEytKyT
         wK5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634757; x=1797239557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iu+QUnBBRcOfW30M7/AF1m6duicwh+TnnkmaYl7DuNI=;
        b=qzLgp+lNCUog6tTuHs1wPzesuDGZ6ZdyCK/3h+46Q2csew2alIbvctNxm/h2+9Mlhe
         Kb1enMre/rr0mPcXwn17PeNcZOyRApqcEBfjM13+OwuFryOS/ogV++ouwTwzWBC6VG2y
         Q5nOfrhGGtL1wyGLk7UZdFJDterq8gTk90Lpfp4iumuyM5e7kBlBXKIJofnmVyh4UzJQ
         JRq089EcMRkH74nfDVCo4UjC9V7eC+5EUS+ZAK9zTHwllHEUBaMyk+PUcHCtLd68TR8w
         O6NUtYr5SlulCVOwMPaFzTNf5ssJAyhzfFlMwHgDhoi+l3dCcDlO3Kzjo0vskQRXcBxb
         k2CA==
X-Forwarded-Encrypted: i=1; AL+hErH3lFtdDqdOBHpKlkXkkonnHZoDizAmFJ1jPNTeGgFjyBIeXogux0+jDafwQVRMJK/r701AbTob2OOG@vger.kernel.org
X-Gm-Message-State: APuU4Z/UicazJ9qCxdGt+gxLPZi3b7kADar9JGlpYH4ZJ3P6cXqT8sCh
	UykWRmzipjLWzbqjK5gTtJ2TcXsKh/ERiDE8AaNdphWbxGUn8Wv3MQkTab24fURg8THCo3fN9zE
	Vaeis3lW6Peky7FeuJdO/165K26rFYUMEDTGKuiNbRekQp8S38AgaiNJRpCdBm4D/VxX4Gk8q57
	HR1Hnbx1RK9oLjhOmLEh3hsCEgYyODzxJzh4SFDIE=
X-Gm-Gg: AZFdTZeP8l0RtN9yjHZLk2jw4kTPuhQKNLkEC4nq56tH97L4QcNIlE4WmK/KX3j1D+q
	fuUJbO2fK8dra0F2wCL12jTSAv/kt3fIuPTPmFTr4nAGFHJDt37mm2ML3oYVFZzRdl6mHJq5zQe
	kEIFuoGHZTynXNAD72wXsRtxb0Q0iHTMdysBMGbFSMEV3HWOYWZjxrQMftwKwpe5833q+LjAaz9
	lQv+1jtOmtvoddOmKLS+gHyNifFBcHC7WmHasvXRg48nlC0jPdXoSS/rjaujoMFSo//fhTVmdG3
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94a82f410a2mr1429858585a.79.1796634756913;
        Mon, 07 Dec 2026 01:12:36 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id
 af79cd13be357-94a82f410a2mr1429856485a.79.1796634756348; Mon, 07 Dec 2026
 01:12:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:12:25 +0100
X-Gm-Features: Aa3M54p3BeQshoejIkNPyquQ4sFpFKbWsmdvPVEV3U9qJ4LlJnDiudh5IfjZKZU
Message-ID: <CAFEp6-1z4Tk5vQKvVepEVMH0Cs=PR2Duq67fGXq=o_e8JDKFCw@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: _0iO0W3K-W0UBw0RxJTy6HuwrgVNs-Gr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX0ba26Oq/q92t
 X77/j1wCEFWVdA4IHbxO0sQta9a43zgB+NjAse3HXPIRZLhbJrU+rljxNZCT8XolhFzAY6fvcvL
 Rhy+ijnN9u4JT9he+dWcFTeH+CenJ8E=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b167885 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=CmquAPIWwwBKMWkGWwgA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXwsBZWRnEvjp6
 oCCfF97KukUML5hc9hmhDzOn4qh+i+MjLF2upE4ks/Hq5kQX31gWnySai41XeUZxA6bD6X6hFZn
 8h1iyNdL18RTtGjxx+x0HQPvyWMr0zcSkiYaQZnvPehaDLgtwzM7/TNo23hYOS2/h/btL3301We
 4KWkvRLqVCEm7lgZ18Hule94dmfmpBXyEQA3d9fZkaoHt7XYwJdlJXP0FHlE9asbAkUw8FfRuCA
 Iv3Eppe6Myaty3PHfdX3/VOxsQelAHrt/Jw0bbVObXNRIiAxfTh5X/3p1tBBxMG48g+5L7aDj3R
 AAJ5WR/VYa5opdlR6v2mhXezukAfWgR4xf5y/T6Ifn8FTh1ghFQ8hPHhGpNkHvYHADle56OFRGB
 v1uraxZF4VDiQ5K5u8zW4Fp3RAHPptW6YRRLHwhKbnzWM9rXX+xn3+Gxre44DYd4u3rp6QdDO+v
 HuofgvsGUuWkUUIL65g==
X-Proofpoint-ORIG-GUID: _0iO0W3K-W0UBw0RxJTy6HuwrgVNs-Gr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Add the two Camera Control Interface (CCI0 and CCI1) I2C controllers and
> their TLMM pin states to sc8180x.dtsi, left disabled by default for
> boards to enable.
>
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++=
++++++
>  1 file changed, 140 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d..401b4db6a4d5 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>                         #interrupt-cells =3D <2>;
>                         gpio-ranges =3D <&tlmm 0 0 191>;
>                         wakeup-parent =3D <&pdc>;
> +
> +                       cci0_0_default: cci0-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;

No Pull for default state please, use bias-disable.

> +                       };
> +
> +                       cci0_0_sleep: cci0-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio17", "gpio18";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci0_1_default: cci0-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci0_1_sleep: cci0-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio19", "gpio20";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_0_default: cci1-0-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci1_0_sleep: cci1-0-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio31", "gpio32";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
> +
> +                       cci1_1_default: cci1-1-default-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-up;
> +                       };
> +
> +                       cci1_1_sleep: cci1-1-sleep-state {
> +                               /* SDA, SCL */
> +                               pins =3D "gpio33", "gpio34";
> +                               function =3D "cci_i2c";
> +                               drive-strength =3D <2>;
> +                               bias-pull-down;
> +                       };
>                 };
>
>                 remoteproc_mpss: remoteproc@4080000 {
> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac4a000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4a000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci0_0_default &cci0_1_default>;
> +                       pinctrl-1 =3D <&cci0_0_sleep &cci0_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac4b000 {
> +                       compatible =3D "qcom,sc8180x-cci", "qcom,msm8996-=
cci";
> +                       reg =3D <0 0x0ac4b000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +                       power-domains =3D <&camcc TITAN_TOP_GDSC>;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       pinctrl-0 =3D <&cci1_0_default &cci1_1_default>;
> +                       pinctrl-1 =3D <&cci1_0_sleep &cci1_1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ad00000 {
>                         compatible =3D "qcom,sc8180x-camcc";
>                         reg =3D <0 0x0ad00000 0 0x20000>;
>
> --
> 2.56.1
>
>
