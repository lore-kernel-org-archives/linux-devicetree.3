Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129558;
	b=d1ywnX6Kkr1CZ0KkiOE3NA6x0dkH6+klGPygTDBEqcz5rrt8NBNASm+w46tyU7JOVNo1
	 AKehC7KHxqZ0S/h5SLZK2cOC5LdzkcsvXfLQMGrSdJ+jBMdnh41AqVQERFMLOc/Iova50
	 LCDDmfcwgG7swm90eDJWPPAOi8uvsXR4/XG26hDMEzT0S6n3TajkCHzSDZDpptY4Vjrhg
	 1m/tNfJ747codVL0NQEfkqEQkskZdLy4Nr/5p1VH8eTvsOkQ5043HJTpgKLSj6VTbNj3E
	 0z704J5sRzycW3DnBl/xDKPm3iL7QPpw5Fob9NpKl+QdfKYwNIYXmJ5vZE38hTRGvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
	b=LzJlda48pYy2TTE2iIxXbdgLBKf+JqlAhgTJjbj4ubeXI2aV2qDB3TycJBPJAk88ku2P
	 RSchjXK8NPtaNpvZR9y0pEg0grI6VPROR65O3JyiP6Evrc41srUW0PhmqjaEBNYTOl0MM
	 dJ3+Qc/9ycoN2cY5tbdwB7oXjpatRwyc3yC1DD8wwNC+5jC+mfZSm3t3hJa8HYrnHMMsL
	 OFERPsVaYlPEK5MJj1Ica92LcsYkjJ6c0SI39NPBt6xZ3NEkLidovBIFsbcxyCRzqypE8
	 dcyRwmAqn+9BIJrSb1pa/CHGlhrwCg2Y70IUrOcvB007Z5/rqgcLcAL3WkFgh2wKUzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1I1nnuh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADE0606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADE0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1I1nnuh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQbuG1379148
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=; b=mzlcraqPhhrH/Wzw
	bhtkxVXUjnKvQLCt0TmLuB3huDdYhXftKy3KqnYc4N62K1rU5PmQthRsKqnZPuEl
	Qp+2i4Y4W4dlK7TXaY+76rqN4y+celRxLLKMs4AEHvfz5ZT26MFukbnv1ge0r7CV
	NAYg7yLaIppLU63eZsOSxgACGX0UbZOyXrhogx7SsSQcvFw9r+UchToNqTkGxOfO
	wDogWBeXBEOkAN+jmXzRGiRUPKEJHoscrX8HZxKkg8f6USuetqJZXCjGcze/F6Ua
	fFJsrSr2/qULYfuc1U/w134bYecTdCIxy6/moYfmi/SIFamZsFS/OsnBZKxFqVy1
	zalbZg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkc8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:52:37 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ec12d9e6so377001137.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129557; x=1796734357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=W1I1nnuhbWYfHCT7go3Q1OwByBP+Qo0VN5kbJoHGNGonvdWjcqVuBEHYRHfWTCoM04
         84LJxbwZgMrqEs9e1Y2P9KMuKvibE6EauJnLjjO2kvcvhruEHPJSG1Gd2YTRg+HrqrLi
         96GxEuF3mS66q1cNwSW+2drvlrHQN6lchRbs1OzalpGZBFxqxBzr9d7ui6DLvw+fECA9
         6cIqmTnZkGdd3XmIKYrUPl/TUaBr1mGIB0EtIRSckJDCGhA6sUImpAUGu0I5QNyAsFzV
         Fq+I3joMHw7oF68TldNVGP6SJSclHrSrvwiT4TxZ+tAwJlzPVDk1w4gljsfyeB5bmVu4
         wseQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129557; x=1796734357;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=CTw7AywL8xOOPjXtkzS3gcJS0AYNpQoIyX6pQHOcfuYkAljYp2L6j23/seqN9fVvqc
         1oZKgEWjy1z5KmmExVOCCawMl6/Yz6PUAHyXStMRKXjiMFvLwuB6NIt0zqOhSMqv+FkX
         fStnjppBYXg6PjUB2xaB6l895mqeFSb6qHFWITpI/mHP+rUgeY6PVltcFSbzDbVHHeCQ
         iUA1SeLw4Y8ZRNYrjeYdDe7SAUUsQT/g3BgwlXLvKNNeCL9mvysiG0aMXHB97WLwzZsv
         mk1zbATMb4/rZaA992lqpwWNYEUh3jzAZbhq4wxHtl05AEnOrzhSgnA/5MIVIFy1oe8K
         CWZQ==
X-Forwarded-Encrypted: i=1; AL+hErHA75sTEcxPACmj8Dm4t3xlsJVQ1MtMw+dLd1hBn0n73P3DpXgXVWs7bq2RL+LSVwNx8/W4uUhVLErP@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q1IexrVxEmmK3TwvYLnzEHAWxnBPDptEOye7+nXE4O+Usfaak
	wvMjpWEva8S3JkV1CsAmckcTxVD254trlpDdjOFw1/xqrEYsb3Lmz/IxmcWMEI5xP3BU7oTPwPv
	oqY+4+UD5qmrl+e8K91Zl6T+Px2WHHVU69lN2cWu74diM86wpMicL22ny3ZNHFhwmaam55dtd
X-Gm-Gg: AZFdTZcBM7CllbFMcmeRr8hec5q7dvbPdHOKUDaRO676Hvb2bDgLOe1UVyGx4of2D7i
	nn7GVK7m4pwnTRx31I01mNeef2O7eK1rCXWADZbeVzEjiugp2jl1n5eJ/oDNTA8U/gVbXT4Sbfw
	g2SDkzy+3hjdcyYS4kVvCAaxGxUrX5K5k7YDiXDgBqdKNgOkY/KkCvfjx0bZjcTrkmSRiulA+rg
	RbXrvO93Jg8AUgiBpA/ViCoNhVV1WIUwiMWKPHB3OxHKl8ANUpxjE0Fp/6MagpyNMpzo5go8Vmc
	jucLDbNFN0qnoV/d48DV9MOdn6wodx0oKcYZQCboPTz4FtzBL1DE5A1SsK/Y9pQvjY3Nv1pr6AI
	CRxg2D4IZNM1ax8xNg6TXnizD78hUOyrkkRwA/XZhtZhlvvlYYFjb0vLerV/rN/lERaLtVQ==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109508e0c.2.1796129556551;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109486e0c.2.1796129556029;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm1264669766b.39.2026.12.01.04.52.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:35 -0800 (PST)
Message-ID: <5a9f6516-fcfa-4dd0-a810-5bd0d31a20a5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:33 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add
 DisplayPort audio DAI links
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec315 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=aKY4WPG4Hn56_u6L_AsA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX+dB2NvQMJ2X0
 qDJpzB5eezj223Vlq/xGPPiglj9sVW7eEB4TUj9KJYwph6DHaygflFxNFCc/7fMgH8PIhjIoUQ5
 9LP/GEr/D09PT2GPMBDkdm3sx6Gg0f0=
X-Proofpoint-GUID: 3mfI2B0GPYIx_M3HW1h0KdPIlmak68H5
X-Proofpoint-ORIG-GUID: 3mfI2B0GPYIx_M3HW1h0KdPIlmak68H5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX6EL1RSPpzbEz
 AygLyfhER8ATG9UUzLt7vOzd8drvtpHdPU34zr0ILmDRfxrY+J4tQlgiDttp1V6y27oLBwuod+C
 gBlKh01gCVIX3/KTaP2b05IHHJn25+aLe1bo5Voyu7wkgPNDlY729rJum2gP28pTWThkwMcWLUR
 NxSi3/QRrblQ/qB4SyrmvmrTQ1EYqxB2dcnZ7vxSGmK5rpEJW5jEeEDh2B1kSwzJ9L0TsV3gPsO
 CsMAhYBE2J8JE0CChZd+LvSYv9WnhpN3DTBbditrkg/8Mq04z+hGWibnLo4/o45VGriWMrKUvB4
 H8FQZwUe+XP+2tOQxGhgKLwAZmc1K9+iHSa3u2nD14xCpJ8QwA5VJZ8Rqz8qmaDI6uEMu3IvgCC
 ooOAPzhUbOasz54Zccjjbp26ky0XFExmjLsmQcdNh8uvgHqm3BFPoImSGr3PZRfS1Nn8yiQkWmk
 /47WRDibWTn301VnKng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable DisplayPort0/1/2 playback DAIs on the ASUS Zenbook A16.  All
> three DP controllers are already enabled on this board.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> index ca035f10dc6c..70efda9ba2b2 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> @@ -343,6 +343,54 @@ platform {
>  				sound-dai = <&q6apm>;
>  			};
>  		};
> +
> +		displayport-0-dai-link {

Please keep the entries sorted

Konrad
