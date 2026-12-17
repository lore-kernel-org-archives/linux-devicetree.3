Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504406;
	b=NuY2efyAc2Xnc/hoDuEPAMiwWA6pny6qtNTrDFh55cl7GMQHmLr9nYkz0sa0xumlZ0t9
	 JS9Grp27K2vsWDCWJUX4O/fuHQr5X5XCCT01Z+QcQccjsxdMBZq5x8N2eL9dMZAcE3fRX
	 0/8cFfo7Oq91PU2N2eSVNqr4TvsGrlUcFqU/p5vYLlv4o/fTPr5S43Yhmfv3mxMXQND5r
	 D8l29kv0EUH5GCIHe7TGJqSBNThiQ4xxCTaPoWHJ8LLhXYONts8OSnxq6ke4Gr2XYJTJo
	 ldJqfwHfg40PM3YxjieRH+IhiY0SP7uxRhnRxPUxflMT35ls5StS0J5s5irm9Pd7jAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
	b=v5YWBe3+sopKXKLA2sxyirI86GEOmEPh9xarb2pP2nfYgAdp/VA95aTAYbc6MPM+k+lW
	 Qpj7VlEQ4Y8S+qPRGoLhLsWJSHtGGvxIRYqhG8Q8cMj1nopX5gsuMiEReQR453u19rb/7
	 G3V9jtwD4ea4UuSnOvKZaq3oXXl1VOyXjxJMTKinAuqRYIqscXr7zFka7TRDLk2O1y8eu
	 inUgdNMUDm7f4noLTOL0Ve1SWjSeIr2g7wlo6FhfBnB2W7cPIYPVdbCc2CHuHhn+c0EOg
	 kDQVcRclQHI8UwD/WeFsjEA4qv2IIcVjg/U+C1QQ42pwZwRb1JYV5XuaszTW6FRUfew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="If/9RvMC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b87rZgE+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC33606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=If/9RvMC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b87rZgE+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AKLI1013138
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:46:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=; b=If/9RvMCUknUio+T
	ZGbY3g8dysSDryquzpklHOM57XqsnI7KOAKsBau++2pRoodduMix6Q6RSKLQzczh
	N5lccgrlsOLIWzY65P/X989E7OX48s3uQtrdPQrzVyS8Nfx3HCo3LLKcT81cojwf
	rVQP3eFCoDujQ7EmgmcMkD++mMpDsKqLuy8smlFKBbM1J0SlkHwxuEWOe6mCQLOC
	cx6xOzXAK5D14JDcvGVLW/4qLmHIMxQZEePDGGzz9jPOrr/44+bCfR6cnBuWp6z3
	mA3OFZ8aT5lJRefJgxMpkVQkkTgFa01qyf3Rb9LMoSNYySAWpi1FKO6MRLK8C+OQ
	pbw0cw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegbms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:46:44 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so1822071cf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504403; x=1798109203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
        b=b87rZgE+lHbhtvZwed/2AmJImG7XrHllahw/QGdzWhuu4f5C+natCi2YgiO8fpHVwO
         oFJ6N8xZJ4H7RZerkXbxTNRUlZNBYUu/wk5t0YzTm05veIfZZW51G0h2aS48bcZIJQfN
         4f6/btTHu+BTP/9FKAkdDl3zfkGP17rCpkDwVzLzt5Dnp4XjUKYi3i0E5i/c4V1+oMeH
         eKD/kFMBR05m6HQEYQmYETBE17ZjeLKAdeBfZDxHn+8iIeNP9kuBivXcgKT2sKL2lGpN
         XN2xb3T0qOGrx8w3NK2u/Bwb26Wm76t7SCbBYDKt5vXjjkNaFGFLN/wQGhnSsHVvvEH1
         v1Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504403; x=1798109203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
        b=Z1NimUjiIJdNzSkWndbbW9q8FXN5Ob1y+agx7ar9Si2dpeJFB51L9sojlN8q0FAei3
         /kjsE2BBTbGu46iKraAZ8Fd5v8glm+7ZLT1bLC8Ss60QP7qCQ72iswJGWvksKI1tmDLW
         AKLEyPt+zj7gmWn5sQkII0gibnD/lznHVfDNLpe7WN0b83c+5+ptaPGriEckquhBaerM
         RXstMYuQhEWa7nnMPYd+g5ot4AdqtdoD9cd1/BEThrHE1cNNd+ey8QdWr5i8ec9nn8kW
         KT8mGVhM4SfETcyqA1N/vtN9oGHkysPzAk9kz2oRP479G/57c227XxLzLk6on/f70hs2
         LZUA==
X-Forwarded-Encrypted: i=1; AL+hErGXv6Bb429sg4jNLWE0lWUnt0KOsZl3kqJMDHYTDPG5jQBBYryhmEr26R07eZ9t8CmQn4ZQaFC28+tT@vger.kernel.org
X-Gm-Message-State: AB4q+uGvSiC6YgK8BQz24MxV1nPOI8hF2JJiL7AeHfvvJsp+lIT3KIXk
	42xkHhbACri4aox3D87rNy7Peqjq3vNaIOaiZ2qUbQ7zvPDNyO8W4XnnQfQCsmAM58GvaX5GuSu
	lSbUSlK6/C9PxlkakCfzNLoflaeH8FwuUb1zu99cAZPRkAMjl5IZEWnr79Sh00o70
X-Gm-Gg: AZFdTZeHmQt6RNKf8KorCkeVMqkipk02ufnC8Vw4qHcxzpFAp28e3thtH7Z3biQ9jaN
	3IUzyISOXIAEwNNNDNi0kGc1KMCuWZRLfSdDye/9QySCdTu/ZkN7RPXGFD3VgKOdipTJfzpPAg6
	KzeUXZ/LSkeoS/fE8d45guI3Z/o8z6BuWE2MkMz4ZaCnzyX+mWFveKw7XHo+LghwPi2xULGQdta
	0bmHRTpkizwSmxjRE3dSKFzBLqUWjbrxqYbPOnMvQqJ39lFX8WPdfCN2I/0QvfQ0zptHy7/g0BL
	CVUtr0c1YnVL874DMx/KZU4E60NGHJlVzQAhJSB6zivJP8yqpEe/c97E24Kg/22WNEfherGZc4/
	GK9w29nyhGA9yxRQPwlBleEzNEzjhtFgg2Ld/wSNixrGUsiyOFucRnevkU3dIRinyISNFPnuu5D
	dnVfZfFQ==
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr22400641cf.3.1797504403575;
        Thu, 17 Dec 2026 02:46:43 -0800 (PST)
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr22400431cf.3.1797504403158;
        Thu, 17 Dec 2026 02:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e69sm161834766b.75.2026.12.17.02.46.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:46:42 -0800 (PST)
Message-ID: <f92cbd91-1da2-4e6a-8339-3bff01b54ccd@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:46:40 +0100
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
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/I94E76VljcP
 uDCMLBG5DVIhmRuFLOs4cby7KLfboAPVnzIg/axr56pVBu5Sc0eAAJRKDXhHdpI/ciPi2AppURi
 HTPe1NrHyNdD84cOZBhwW26aHhnh2n4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX0LsC5mmMICkC
 /eJ62BKnZWJaRpy0VPQic5NiJAsZg2Kkf/4B1ugRayUgJbJerZquQzc0+tom5op1oUYUapZfvca
 nky7DaL7/CRBBEpq5KwHdeMbo8BKoIfuozQOeIXioftVJeUzkaVoT7PP1ygaQ+dMTLnEhIfnK4p
 UEU/WgTcJiR/3amYlQ/P+TW9tmjIiETJ59ixu+GiqHTBO/tU/LnyA+8MElMpvbgY0LRuMs52kTI
 uDWMgI3sEeuQtdqFnPwK9mgDtHkdcFykbOjgxGA288HtwHL7U2cmhv2H7Bx0ZNlKFCWeiz9ptlM
 nRGhymIv3zcelVuvwGzemBimDxi2P7Hz9x3bm6W0nCsTdHd7yRNcg9nU+dOh0+iAnrz6VN2Jvs9
 jQdV5xk/703FQn3e7VdunCK12Ztfq/Ffryu0FA0Eltih71XYmWGXLbWo3nLjh5SVZuYBpPQof7v
 fWu/4PAUs9IBkOyXk+A==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bd94 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tRKOQ3az7AahWm5HW2gA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: G77S_wFGL4TchFM7XtTiD_r5_h9LH6PH
X-Proofpoint-ORIG-GUID: G77S_wFGL4TchFM7XtTiD_r5_h9LH6PH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 103 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
> index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
> @@ -9,6 +9,9 @@
>  #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
>  
>  /delete-node/ &bwmon_cluster0;
> +/delete-node/ &camss_csiphy1_in_port;
> +/delete-node/ &camss_csiphy2_in_port;
> +/delete-node/ &camss_csiphy4_in_port;

Deletes are recursive, this is unnecessary

[...]

Konrad
