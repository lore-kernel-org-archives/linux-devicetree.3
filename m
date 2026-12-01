Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088572;
	b=UVsCn3kgynEPsBBYUdXhzMXLG8G8EalJa5uBukCdxu06lhizrbH9+L5KsepviXVfGOtW
	 scCdlCNh5GGNixzZWwmF0CogG65g3vanhFOmAs2nTHGgCrUZmsqFLo7XVI06hCQgbPPWf
	 cnBCFJwDXMLuN7LjxCwkLZ4EKvdcU+ZzTo0rU6W+dBY6BaF3+vaDOFSQA1RQB/XHvufW6
	 aYfOdumtkSEjRcBAtqhgz2UOvXvo59M7ISDZNSW+Q2mPEDGpDadjkULOdMzOapRy+beMY
	 YgSxHcM7dcrxU3QgAD/8PbP7LpqephxXmVEKpkZz8Us9Sw+ECJ4N73wyfyG2aHP0e3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y/ShOjW6UrCdb/REceTTSJRag/Ev27Fyp5nFRgpg8v0=;
	b=jutXxw+A2oEBedfF5w5DGB+9eZYudtrdG1/cXZcXgs9+H9rPLbz7dP/EpPVlWwYX2CxB
	 jQsflVmTlhCOeZwZBnAqZdOiF0B4W0kDRDeAMsjQFNIoQ8nA4C5qwyB+O1cTsD9yKpKmT
	 d7/pcsQ3BtiB1bo0IDqqcZf3Pv/NPRu9XJCi8pH8ktC4rnUadjjgAMSXkcRozMd5inatV
	 c5f+u/hRA6NOHMgHM8w4sCF85lBBzA6N4KRhbbCASmUiXGhm89fYmRvpc2KNfxYQgVthM
	 fylrHaYjhl9qtA2JBG26l/C3BEJ9oaLk+uqYGP6rhBvkVDchBiQTj4GWQLmvDI337NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNftEGc8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rvkmx8+R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982F6606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 01:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TNftEGc8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rvkmx8+R
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10XJ2n3707256
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 01:29:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y/ShOjW6UrCdb/REceTTSJRa
	g/Ev27Fyp5nFRgpg8v0=; b=TNftEGc87JvvSmVARaaJf17DAT+MFDmWoK6qYoBb
	M6yVBpuSClThVQ8/A2G3RG0fE6GoS0ZHSuTlHgintyCKCxVYPrihnwc76UUkoMyU
	dNVJk2JCTh1xqPZmPzraeo9KO0HjiTG5HqvX4yJTCipZ+K5g68i6ZPvNBkPGXzNV
	SeTKSEpbnG7+H2hxNQ5WsKuoK64Qae9ZETTgdHacMPISuayPu5badVwpfqOJX9TV
	ddb+oZ0oKqLkyrLlCbVxwO5D8DwTjsscBmMzEcRvyS2LPVg9IP7DWyr0027dmpj0
	vKvrisjAY+nfxWRyE3ucgxQy7kxOG4ubw+QyjHz8tyk5uw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfv1s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:29:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b588e4bd7fso6721771c88.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 17:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796088562; x=1796693362; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y/ShOjW6UrCdb/REceTTSJRag/Ev27Fyp5nFRgpg8v0=;
        b=Rvkmx8+R7i3xbgQ+yHd5rXdGTZCPRcVPx3zRb018Ye9uIDbt+JAf97qCogvKNcIkSj
         E+r8UDNRf+41TAJbhlMDyqyaOBd9jb+clMPTCpxBbS+rbdqohVcaSeGvACi/GwBOvYRt
         4Eq3azUW2NKPIyaZEvkaTG5sTMFTw+d+NZE6DkQ3SYyEjGr+dRz0HMczBfGeKQFGSrFH
         YuNtlMPrLsC8lBWwJoU9mJHwXoPaoJLweRnoqEZKBgW7eXPJTRNArk4Ehr1RcjIECWxZ
         mmRB8U95pg5GaErHqBhQcAiG+rP7dTzK9uibHbSr0M21taXcvUxe+GsoiBEDK6etqcH7
         TXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088562; x=1796693362;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/ShOjW6UrCdb/REceTTSJRag/Ev27Fyp5nFRgpg8v0=;
        b=igNk1S002RSAOvj9cDB1lkrn084wAfC/zvGKNSACEz6DE139vW5VqebVZO7bCPJQ5N
         hQZoHso+6Z6ws8r0eW4BhgbV1+d+dcFUTYNRmGLF/24WzvRH4eSXC51kWkGKyo9xgmDK
         r8by2KJh1iXUddh4h3U+kS/VGY2MG0ywWbLH7oIt1Dh+bAPx73ZV5aFl6f8rOpmyNdTC
         V0yd+3+BiTJknTZERSRtnzXO0ZkcfrSx+NN3dpZDHdMX6RLgyCOcI1byUeR7Fl8Q1Ed8
         9AkVqNSYKQ/X3iDd2twuN4qmLWiFmsBd0O73rN8DgahP28/lXOANuExTmIzox7JK1WHZ
         dI2Q==
X-Forwarded-Encrypted: i=1; AL+hErGolfatL0KmD7yF6edjVLMO63MitlWoY7ThcxamjgugvYDPRT+RjAvlGePP/mgIWSEtg+3SkPlBPXgh@vger.kernel.org
X-Gm-Message-State: APuU4Z+mB/vXMX27m62NsLG49kuYF7N482xOLdY8+x5rgE683ZILYDxu
	lwR8Q+SA2ILh8+WPmZv98p9zTE7TD617UMtjMpSjvlDhMLlPrGevBt4feg8sUHkYXDxt0LjqRw1
	yLUCRza7rijc0lCBxSeyi3s6RN4AgMs2JDF2/aVT68tmdP1wC2Os+9/hwTV9KRDrw
X-Gm-Gg: AZFdTZelC3Ud9L1b91RYVvRMNgIE2zunnbL2nTfS1AP82mF/iHgp6uIdiDJ/9VCRVtW
	qk+AmxwxVlhzY8Ifo70coQhgIgLX7XwYiJpe75RY4PX7DIVrbrjJSY5hnRAofoq73JpRupd0neW
	7IHMA85EwMiVdogTajSBKa8WbuF9jAwMxRinYGtbYbS3fIG/fwHceAVIk8h2ZgAD/TpG2IknlBQ
	2t89DBD8qHqipM8ZRvsPU81u/UWrw8OhBzi2+POpT7ydqec7XD2xcVuJ4U5XlzJ56+WsHaPbiY8
	T3TrACx5nDEBi22yWKXbdM7g2vpy136qe3vleUeGLWAyiOEe74xrM+mvkE/8W2WcluylZTvHfkw
	m47ra/WyAO7MTsUYmdRM+ohx0SrUNo9wWyXWjb4kXKQsnckYQ3k3BJFOkBrqCh55cE3LPa47y1q
	8ltBZD9mornT74iw==
X-Received: by 2002:a05:701a:cc96:20b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b5826535c1mr20385769c88.17.1796088562020;
        Mon, 30 Nov 2026 17:29:22 -0800 (PST)
X-Received: by 2002:a05:701a:cc96:20b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b5826535c1mr20385744c88.17.1796088561542;
        Mon, 30 Nov 2026 17:29:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm95397517c88.6.2026.11.30.17.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:29:21 -0800 (PST)
Date: Tue, 1 Dec 2026 09:29:16 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Navya Malempati <navya.malempati@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: Add RPMh sleep stats
Message-ID: <aw4i7Pjz8PPMvK-R@QCOM-aGQu4IUr3Y>
References: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX4RxoiJLoVkDr
 sSZeeDI1it0MqmgW+tYk1qVePzwNE0twhHOZMnS8SlRU4T7DACAUaFmkfQWZt66Pv+e96E6LcrG
 gJdmApnMEzQx/s9ycN7G1hKhg03pZ28=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0e22f2 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ekM0m0mHu-vOeY2naEgA:9
 a=CjuIK1q_8ugA:10 a=vr4QvYf-bLy2KjpDp97w:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: FwOf5Sn4bk_QzqykSSUOhBwNHcbwJRNE
X-Proofpoint-GUID: FwOf5Sn4bk_QzqykSSUOhBwNHcbwJRNE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX6DP4lCMapkFh
 LzB9vDiehPZ0ynZt1Fw9JsLfsy2/eePBTzWMdcg3jJVOu48yOH6LOemh7jgcovfbBrSfFIuXeJq
 tMSP4HY8UPrisOXXq+gWeuSkUT24oUMnhhvYLdEBqPmzuMU0exTyfx54A344ZL0dw+U13DvLOO1
 rTL1bEIHcIW8GiF+GuzP6agavWbMV7qeu4T3Aka08YogzuEn/HXEzNs0w4Drhao1bJ3PuMx4Cgs
 /YrILK1Wn4RREYGIfNX0SOj74LaJt6QmlG1bgJc9kIbFlxlEWboDZAoATTy/RqK4Ust6WlMdOox
 fDI3bg2COPfgIlwFjhx2QB23GPy6OWOw8gpYZDlmUeclW4sFt1KJQZth6MWPNC21/kWmizpPi3A
 zc8MfZ8wTP1AbUK2b1oONJa3q45NrXO5JcMMaJgRZ8waKXgG+vT8gDOKauM5myU7T6YAeDagJ53
 a3xZquuINGRx3SEWGbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010005

On Mon, Nov 30, 2026 at 10:40:26AM +0530, Navya Malempati wrote:
> Add RPMh stats to read low power statistics for various subsystem
> and SoC sleep modes.
> 
> Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
> ---
> Changes in v2:
> - add the stats node in nord.dtsi as this change is not variant specific.
> - remove the stats node from the nord-embedded.dtsi.
> - Link to v1: https://patch.msgid.link/20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com
> 
> To: Bjorn Andersson <andersson@kernel.org>
> To: Konrad Dybcio <konradybcio@kernel.org>
> To: Abel Vesa <abelvesa@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index 56778dd444e4..c4100208bde6 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -2386,6 +2386,11 @@ pdc: interrupt-controller@b220000 {
>  			interrupt-controller;
>  		};
>  
> +		sram@c30f000 {
> +			compatible = "qcom,rpmh-stats";
> +			reg = <0x0 0x0c30f000 0x0 0x400>;
> +		};
> +

The node should be placed in order of unit address.

Shawn

>  		tsens0: thermal-sensor@c22c000 {
>  			compatible = "qcom,nord-tsens",
>  				     "qcom,tsens-v2";
> 
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261127-nord_stats_node-2e73e579b864
> 
> Best regards,
> --  
> Navya Malempati <navya.malempati@oss.qualcomm.com>
> 
> 
