Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588276;
	b=RLVTt1o3WY1JIluwSr/IIPknOPuQhVTDlq2TSmbrQWICHCDIHLfqRVumFZ6zQJw0W71g
	 7XV96KHQLJDnjipLNxpRUjPVnKLs7SmO8Qn6lMcjUr6+DBcQij+HKVdGgIyDWQZUsXwcQ
	 cd7/HOWwi3yL9xNBqc4Jk8NBYDZfn2cu1QPTjb+Azs5kFWUz68hfgoF3vhpWAX4XbDqP1
	 74irXBcpicaA0DCnxYVpPr1bmtJV4qX9xo8m890UE8ZuHGvIbqbey9bm/fhqM1AyHPcH+
	 ETmWkhcYz2PJ84LsGh/CPBeXNZXnLw57obprhBr4YHh3LYVcqwFr4xY4eyjVS5mp/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
	b=qcq9Bjn5k16cqzdFvIvIWVVDKlLnYnTtKo1IM3NBWytPGAq5Kq3cxe7iSluz53gAYHyI
	 jobb04Lflf+Ddb80lyllor1D3W9uMEiFDroVOebg2wIsXbN2KVGCLGYT5UAx/vfEV3VNN
	 mkBWuy5dRRbRGAwfP0x8evqDGklxbveK+9daQFUopFFqvBqkKo6MJCmBjyQWuhhlZZbq8
	 RFJVDpkFGDkcXUA+2S04Ts6LRHk9B5Yp5wqE8UxhWhKqAGHfCF2lLdqk8pCsHAvXiqBMO
	 5VgPgmQ5FEZXQwFgH7by/p43fxsgmKnU8a+P289YsHWI2OGcc58MH224IpVt6vL6HNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FL13hobK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5867D606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5867D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FL13hobK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0C3923036
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=; b=kVzlS0d5xpkHeZ/R
	iwTbLTcc+aQtopR8P5RgNVjTUW9edBPpsBHy9ulxq0+0hQ8N7RBZQXsygA49LJHi
	ePbnqqDOtks1ESOKLzTIcNES9Mz7B7FMwuVfoXa02KbqZVFWeltTjB+h8Hv35x1x
	DL97JZrF82qwLKUmSSBpsHLSc6EyRxVlOus58m6+gc2onQdo/9M3m/z7Q+IvVv2g
	CGSgVQ6GNSUj3agrzdJ0yJssPThREKrbphSSVU/LunW/b1R1EBJClcdNXMIEyzhV
	5gV5KbQo6XCiPft33O4R+XFvOpliru9mk0sty1OPlheYaR6PcTnC3WaIcJoUbBKK
	h7CJOQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu2dv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:04:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so3619631cf.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588274; x=1798193074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=FL13hobKiP6GAmoLuhaKYp9Q4YuaZWR9dZTpHFeb+pZ6w98aUr0zUAUYVkVQcNnWx6
         2hBMULlBAQ/jeGH8yeRt8VSQxBI9dpmJSWCPRlV966N67KsZPgHiWWY6zuXQAJnF/S0a
         vUHp1oG6mAUxLGz6OweOZL1ibp4p67YSgIGVGBt7Wni0q6Ki0JCfazbWVKfM1EczYTur
         trgzUnI3dLPDunfDZuMD3oiROYwGBGDN9z6IzaRvXlCZJpCImw31dbUd1MjzfSZs+8WU
         cP/iFw3Izfy0J6n/k1YSAFAQjMx/Db9X5dGBpLccUdCTQzUijkwDT622W4Gl77NRBYQA
         kEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588274; x=1798193074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=rLNeaqwl5keulex0N+kH1fpny7m2L7FYMIAZrL/vZL7rm4kIhSG+d/vMKN8iPXBaAX
         QZ4EaZ/l+AsBJwmPSM6zmtbjCSHlCUaR93ZUyWNTezIdtgo0VD5ODjHYtWm9MJs5wBwz
         0rfPBxEn/zmlgylAhhn9N2j7p8krGXmC+ittDe8CZN5uQ+EIc1wogmCEiYiwEYqWQi7j
         9xDOxJZl+pmnAfo1qx1lixe5FGNf10ihT/4oVPHcC4S1+rQcQfsqqNeEwz6dnIWDe9rq
         oV69MEvCDksfj0qdNPS2pLwGAmxmMFfYxDO38BvwmklmGuK0H4as3rCHRBxppzVPzKr1
         +vcg==
X-Forwarded-Encrypted: i=1; AL+hErGqrawsDZkX06kUluvDNcLWVZbIlfA6jsc1kd2/GypRzMLG91Zy/mnO9W2vHv33IdiBUirwKbUjBah6@vger.kernel.org
X-Gm-Message-State: AB4q+uH29BhXK8ZwBpGU1KybX5HxwaDi3NHqcm2Lz6xtG2/92vO6q1ep
	MmrIkp7At4wIfdVQD960Pc+CvJeO7XXf07UG6EPphf+WBd6qlbg2SDVR1cl8eHC5iYa8PTOWYdF
	/tLHr1+L3OXYi7z+bOt/7iwtcrKgAqzPQAPh3e3UJBI/h75l6gZZj1FAQ0yifEEdb
X-Gm-Gg: AZFdTZcnoFLhp+Wob/9u/iTvOhteInU+v2wGddG9EN8P4z28tUgTlvFv6H57m18ZiZl
	iyaBqiLvf3ZKDUCFN1vatBCMRK2Wg7xvOJhNwEdamiERfj8av+Yje+1b5UyxqhleDyRdjlx6Wih
	NcoyzHsf/5En4wFCr9iDU+mFsV6Rx3fOfUA38m3f8SKneYzZrQ5k9zOibrOzrwAoSRUoMftR2/j
	QVwSqyG93Yjuvc2v2sAXEwXvAuCD5w4DZFh4WV4WbtXkzBj30P0iryDW5i9Ufkj4eVQiQ1JIoOH
	eB8C8psJK5fYZqaOG5JzuTJKislf4Fq4B12Jj9J7mp8/+ymjqaf8Ix9TceMKohlziW2NZ9Ncyod
	Wv6X84XDS/Mi4wpiM60dnv87G2h3TyjAxFsMp1jQUGv3DHokcI3lvfTuTfyn9yZnfjqCe52FJ2d
	eowpkT8w==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476831cf.2.1797588274198;
        Fri, 18 Dec 2026 02:04:34 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476131cf.2.1797588273546;
        Fri, 18 Dec 2026 02:04:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm28274566b.76.2026.12.18.02.04.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:04:32 -0800 (PST)
Message-ID: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:04:29 +0100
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250533 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=rbNGVt9Aom05c9ncFicA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: d-4PI4_kSAHlLC1Ko9Ba3QgKlb7Ebg6h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2kDGV9wFZ575
 ihXC9z47MXs3Jw2VEWIevOse2rE/1g5f444fZpW8JWVP2HdlpqITAXPlH7Bbw3LUugvs0pXai9N
 L4zc/0wETjtMIAEvq4sApKzCuwMa37sNPs+uSwpUjlwIw4No/O4rQHKnJ3InmaVFOOzTedL6OCQ
 ovKI9SMo3BywBx7xq0HRQrMrCXn64D/4JaOZHZVQf1rjqLviY+N4arNu/bcRBsJxb0diC8GBXmu
 YvzMLftDYaSNvToyLC6opmCtKNsqcAtbKH6q+oLY6OnDRrjH2yxX6KqDbbFMEEZajSm+DzTaGNz
 qGoUeR47fzV/01a9znRreahD8H8yFM9S1SbWllzfvWyKO1q8m0Kb5I5lJWU9IdumFP6GrVPhFq+
 5O3T0f+ht0v0iB2S6XqZvCYBM41mtobNNE159At7ZGEUUVoI0wOiuCh9h95HjSztRHJEb94ZQgd
 zpNcczgT0os4/cT2tgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/AFhTIlXn17V
 4q6dpzGyhXZmeqJUor7G6tkQO/0HPWwXn++7K71sVksbjYc3gCy437JpeKDYkdPAmtM5WWI3W7Z
 0BpS7zR969Q1Bo6dFsCoeXs60E3Vf7Q=
X-Proofpoint-GUID: d-4PI4_kSAHlLC1Ko9Ba3QgKlb7Ebg6h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]

> +		remoteproc_slpi: remoteproc@5c00000 {
> +			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
> +			reg = <0x0 0x05c00000 0x0 0x4000>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line would be best

[...]

> +				fastrpc {
> +					compatible = "qcom,fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "sdsp";
> +					qcom,non-secure-domain;

Do we need this? Or could the driver use some adjustments?

Konrad
