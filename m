Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650630;
	b=XHD7m1V7xSRnh5uqQEu2XcA2FEdo9ATakAUMfOKQwLi2AqevYSY3waumENpFsjOXvFdS
	 aNaorh45IZnnJYuNBYI8fGITDhk5CC82XuBJXGU9m3/gJ6VUnFc4sWx2lZFcvs2B8yOmO
	 +YHt9WIochzn1wwaA4UJqWkxkWxFkV8pjAjP8Ze6kGJK0ojkf19jp5uy0duJ5ZRi+5LAu
	 hDwM4Zf7UTaHZHojtPIDgwpB7IZsFeYJXoRplopHdXemA1gKYfuJLXeZwWtZKwXhsZU4Z
	 SYGKhFeM8uCsaOtzHuMy4m7JXK6QbpOeaG1WZF8FWUAt4TPYrgii/5kLZrxs5GfyQtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650630;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
	b=PaAAu0kt3y5ag+LXRzLX7GpEouw9OAYrVjTcRhMqoxxBrd2/hEtJqXAehZkK/CNCp9E4
	 eb7b3bgygEdEb6YwjJrKQcJ2DaTQVKUsuXijPVmmg+fhJc4MFX6njFnhmV3JgCP6Zwu+S
	 8eZELBaq1jpmlP5+U+yvwLv3TUIpmulI0ic2YzLJ1RJb/RklzRKrqVOG/YqWm84llZhEw
	 Xol1DVkF2WF85d6IMDaJO8IBmEphm7/E6ju0YN2kbMrBBW1d8JAQP8i4n7izV6t3lTVqk
	 E0qPRPjvpQ3cEIwB5L07xAup0OaEd6RYQsLGHtavf8ril6KrZu2mNhRYvw6R2YJCJyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D90606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IP4Z3KWM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U8Du3lU8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CxYJ81751326
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 13:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=; b=IP4Z3KWMMtd4lIEE
	cwzIFdzPYucJuy+AU5zVPoFguyvbTA+THXofYCfJfkIC6uYg29l3/rHAYV8EYpoG
	KsFxaXlf3no2n/F9uKwBnRMZ3Nl45H+HFP2Gtz4DHCCSolYjTqmcLTYUdrluT0I7
	SiKxdkl3t0WSEB87oJ9IWzkBIuLWrBvyRYMvOSY5VHwwP6JNNUQsNx2WYRddxCeT
	APvaaziZqGskcV9ZtLqj1JJhGIKq4Q3kQbaA6r0f+amGVQ0/vljJ5gwGJVJVgwti
	wQlbOJuj+ep2GywfB1fi8smjEOXficakSeMznNJ+xGWEov1Q+JbQXqz8IPconnn9
	rZuZOw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vr44n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:37:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so511761885a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:37:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650628; cv=none;
        d=google.com; s=arc-20260327;
        b=oF2i8TlGGBq1YsnDUbs4CWT4geXQrrvtPxup9sUFRsT72tJVKqRzN2glgpx/4V+35w
         uJaUR8wBeRB60KhTQp1gxEgkyZBlslH8Zor5GyGFAhw6GW6YLxTBWfOdfoaNbJC96X1p
         K6kkfdfS5UpUyhb2MxfxAVIrnjkCyBI/PPkmadFjn7Sp6x4V9KxnWzYYyg7QCcOFz2Co
         IhE2wRTzWinTieU+GaRqdZpV1V2q5q8lUbJFr1vNPeUfz0Kxa6yEU2HTudp4x7OJS8MV
         Jdv0AOVeYbrFTkkPt+piCliQaAC5+XGK3zz+Pc5rzoGPcwBdu6cAWHcOT1uoSwE9bCDZ
         WGdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        fh=QA7j7u32r5OU8gdUZ3cZ3z6HRqviC/3SZJL0qN47W0M=;
        b=Neuj1B68gUqYssThb5yBUincPNOGgiOQJdt093HHxJ7AVRGI9ZQqIIrVWNk7kvnXfL
         8ct6FkK+gGNLe02h7pNTsOYwcP8b4Panq/ny7196PiG9mcItHy0g9bSUgjnCkN8Osvkh
         V+u1WbuX7fOzRkoRkkGhMIuv+3C7+gJSDN+LFoYXRkPWbdV2LQ7b2TWHyfPXFWzU2+4w
         +WNgiFVM4FoifwyQfZen7x+Y8FTDXdlnP8Ggo+HiyBuWeDqoc0q2C2bdvz0deLQ4bGCB
         b76/D2AImvMnLMhjEtiJnl/bFzA7z6i9tTq1nSSpb9umOqdf7B4ZVG2JodF40UGPC3Cg
         Yg7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796650628; x=1797255428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=U8Du3lU84zyYP6I1K2ro5mlzHjCoKgob7xlck7Uo09K8RFptgpJrqYT1ZEtC3u7E/3
         aafwPHk/Ng4b59DX4Fi2TECpGE7G8+oQN8cHMnvcAxuceyiwl98Tf+UtD5Y6XBrbP4k8
         ylkBAtDpBupWRgzRcgymg68SM7cyj2UF5R19ePqA2TrU8KgyX4uvxB5FeTqWzAWT9DFX
         G6qfCziqcFWWZeA3p2FaeoQjT1yDAU+7CLColmV42AMTLUrZ8hDlzkAN86ivu2s4mKv5
         I2VuX7N3woNUV1U2UxB7M/ed3OqmIu0EO0cMbnk2WHWK9JA6FQWLd7bwFI3nhVh7OTlM
         mZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650628; x=1797255428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUQ0ya2Tp4BHhHxZDUJgu/4w6UsnHYDUPPn4Y8L5Owg=;
        b=BsVoxJSW62dKXHcVcuyK40d5jOEt1Amu4ek2K0B2Rj/T6tzfMFynlQbXmDHDa1Th7e
         1eTY34bob3sllJZ1yH2cqEbffr1KgHHKIZtXHWZ7oa+61uVLuVJfqMi99BxBFsdUbjpo
         DoNNzUsCaYo0/HmQoZdwRrFiRNkIpzKJi302f8Iom0YUtU1z1hpqNP7MWiWwvcN5n8UM
         0Bm0kghieZdFMhGi7BiusnLyHjErn243r+nVPECpCGTczcoGKSmgyCj0saVIjniwIfDz
         S/8/dXEC1kpPz4pRPQZMLlueaPsSbAgoDv1t/TlZ0HHv4QbVlZHZTOUrtXBJ6PiTWB8B
         AA7w==
X-Forwarded-Encrypted: i=1; AL+hErFkiRN22+4O8Wgu5dwEKBz/ZAKJzcEupS3hCLAqFsnOV7ctxyKcGUneea5EKbnrcxVK/Fv1uq5e8FjQ@vger.kernel.org
X-Gm-Message-State: APuU4Z8N0JBlvDs6m39bJAB4lAVa+mPB1sIQM4lIheaSErgE83O5oxW+
	aXauiDWcHIKeomQKSLbjph4Sn8L4OMFBGBzs9mzC/fXtyYjlhMoEQ9DEY+eo+6GicqG8GVMhFbc
	GA4GVqszUwchSxj7p8u1TZgf9tgLKYaLCU9LmWXXwV9nkkCd2UhjYsyyTEyLBQM6eHRwVGrkrwc
	JG3V+LhrRYQOd6jDTdI9ycWiWJmifbGParxRzAZwI=
X-Gm-Gg: AZFdTZezl8EjVwA/LKMzvzwOhQcWWdM77YdrwdrqCf/WVCoEYeu8z9ALc6nv4/Ab+Z2
	uncBEbmfAz9l9l/ok6dS/FzqvbZi/CekNRNdIkx2t0n7r+4v8KJZ4IAlfkta3FJeTTEZ6ehxi2u
	g+xXzw/2Muvp2na9JHrqQiWruNMc+8seFNEqApzPwPaI0Fjc2b7DPC8n5MXyaw/D4Uo/lE7l5t/
	ZTwSGcILOZpkij4gHx8rbQAMdUcAM799hYig/LkCD3kYQhhnVakaQgVsxmcXpqdFRDr2uFFPiLS
	bCJA/nZpjafRWA55p6DS0lUoDZCs
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id af79cd13be357-94a82dec972mr1562893585a.42.1796650628349;
        Mon, 07 Dec 2026 05:37:08 -0800 (PST)
X-Received: by 2002:a05:620a:4384:b0:949:6530:816f with SMTP id
 af79cd13be357-94a82dec972mr1562889485a.42.1796650627835; Mon, 07 Dec 2026
 05:37:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com> <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 00:13:00 +0100
X-Gm-Features: Aa3M54pU0cJcXtvTG8ZYqXTNcICAkSIeh2W3zPc_IxpZz_Izjs9y0LfigBb56Lg
Message-ID: <CAFEp6-2UrNHiH-H8X9fF44oAmifpjoKq5GCEKJ+W7c0ZM33nwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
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
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16b685 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=YzdV1Kk_kSow_s6W1ZoA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXxJsRPYyPWSKi
 p8t4LVUSY5FllDv6ziw9ihhtqvsUtKtSA1ljL5vztTBe82t7lj6oveLK/SM6kSP2JGFaqvdMn4J
 Nf+xH4OnwqVeQvGQ5rNU/iE3EjZvvqSeuDbJLzwbSIecuSMX80j6J8BKbtf21FaicCDIjZH35yd
 nXMdXjuz8YqNh8g59+53mB3ww2qerxh8bK2t+kSyPfItR00Xb3LVvK69bHxQnNxz/et7yMBaKE2
 noWckOGDJFYRQYseFAjmjGMgX6Sri4zARcIuCQa7Hboznef7EyPMWgUhCgJui+VSNkeTg/JzILH
 2jIjotSLn/EDHgmSXkpbkpnA2V6QcAc+S9fTHkxYgN1gg+H3W2JETrNRgmFMDxipMfLqkT0fE7z
 VqO5OFcOR1YfKmiadRYCxkfi8Mv/y5/nO9uw+KdiIFKItLbVQiGqCh5ZZ17QFbLnG5Nv/f2R2lE
 udfHRBie2q2uph3+QEQ==
X-Proofpoint-GUID: 2xoKxPeIY59zGtgmNbcu_tgKvWeWHdM7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXz118bHbYKRKc
 47JEyNNyYozqGpITEElnQsIz8qs/WXU6VokSkj7a3OXOSGVQGYZ0vllJRNOyhw5TQJ67tVIBODq
 BG/QrQhFizS0eOoby6WSW8J1VlNaSAg=
X-Proofpoint-ORIG-GUID: 2xoKxPeIY59zGtgmNbcu_tgKvWeWHdM7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070044

On Mon, Dec 7, 2026 at 8:50=E2=80=AFAM Robert Ijtsma via B4 Relay
<devnull+robertijtsma.gmail.com@kernel.org> wrote:
>
> From: Robert Ijtsma <robertijtsma@gmail.com>
>
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
>
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Do=
cumentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> index 1e8def25ec0e..f43623895dfa 100644
> --- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> +++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
> @@ -33,6 +33,7 @@ properties:
>                - qcom,qcs8300-cci
>                - qcom,sa8775p-cci
>                - qcom,sc7280-cci
> +              - qcom,sc8180x-cci
>                - qcom,sc8280xp-cci
>                - qcom,sdm670-cci
>                - qcom,sdm845-cci
> @@ -257,6 +258,7 @@ allOf:
>            contains:
>              enum:
>                - qcom,sa8775p-cci
> +              - qcom,sc8180x-cci
>                - qcom,sm6150-cci
>                - qcom,sm8550-cci
>                - qcom,sm8650-cci
>
> --
> 2.56.1
>
>
