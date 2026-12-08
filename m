Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734714;
	b=BfjUSZEGaEuziFRSymNg/pBXK3DsreHWu0e70tqCRXRsGCcyxGx9R0fmrb6AFl/LJPQg
	 DNAcNK8RMuk7PJ9Atpa57bek8Ti4eGjqBcT/0sYACkXXq9TZFyA33sctNLNuK56riPXyD
	 W5wFO71ZzsQEkF8Njr5GSOc8Fs1cxbQLG3LSUHvU/a8O5ORx7zE8tYg06UO7AA02s+BvV
	 mo7HEtEMbvftL9Po8zf6S6SHokhvgovL3+/vq7divLo1DM3Yr2sJJGAB0FrZw23DZSV5T
	 bIqYSUCYDIOiHGzJre61E3gxoCo2tuKbhLnfVVfOPkyGs5HWkQU/xFjvaJiPwJEEPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
	b=vIgMSfhWKRV5T5If/fT2LZYJsCmbmNBTWQmlhaL+2sA9srZuqqf8dkYCKmOMXem+krAW
	 mL2//2Jr1pS/H7ZvgzNJynyd1QUmZcDjdj9LQqkQyov85C1oBi32QU3oBAdSG/QAgp5TI
	 TCAb/OA9l8gLIMd0syGqtAo71vtSY7oO9VE/hjNx61B4vJ7x0umDnkwnGBa1yfZP4Tgz9
	 onkF07OYE51sNMeY7u3T+4q0OZiuBISrfi9q1Ntpa8FoOTacrfZdvEgij5ruz2tsGOOBu
	 cvRqkD4MLj7gbf8Ry+0CNpFcMqpzvYmVvipRrgI1OgNGrvQvHI+NKBKNv+3yTgevUMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB08606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 12:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQDCh2119418
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 12:58:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zJGGBVrzb97jQcMzJIciQ1JE
	qJL5hRpix7UPnViIeps=; b=b5QcqRjTmIhmMWdyRfeYwtHDlKnsME/jsZ9CU39Q
	IBSwmCEawuDzAPgMQfVCK540g6iz22F40kUNCvVRLMa9oTJIIDa925Q0meHPj4fW
	rRw35jnTMipzwyZ+pCdylDYwew+7zIkU/Ez+lpSPVG9cKuA/mHBy8YrDfZWDg4uk
	eEy3PqO4yYM//1jRSpHmUZusE0XIrLtQzCXAjqzryyiOanpdSk1l5p2QxCBFkSWf
	xpZO5fqiliXtVBIOZH3jWiLAcIf5R+JzgVqG1e3SWZC8NcYqI1ToJyueYMI0sNEZ
	OXF3G77SS77cBuAX5Hw4ekpn3Ojas24DdRxhikB0z3uvBg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp951n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 12:58:33 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso868180137.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 04:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=CmbMhIn5lnXM2sOdW9MoPsqmhrigzIkPAkCbCm9eHI4doWdOTrS8mT0BxeUFM3FF50
         bv0ih+iNRrZHb/r1euQy1vhPqV0CENQjZQlRzph/xLrk5znUxOz/hyZfZZLqGNANvktU
         0w31MAdODuzv8Y9QTIftuis8/l97nuz3quDPPPKMQlfCwOzeoQW0M0LomqJ3zY6lW40N
         BCmFvXMJE5cHNI1CYGi3OmWWzdmDtmVLiQcObKek7nxqCaRMQPiNXnD6mwwMqrzDetSf
         lqMvzDZaiWGLbUvymiFLWk++y4b/dHRQFVlLuyyECM9/RQuiGpFpjtqH+y17mCmyYa6g
         aIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=U3KhpQdP7rHue4UNrTWAPoATjc6K3k6vuHdiFiK9tDtp+1tYaojLnqQZruig2o3hff
         OWENtb94Cd3ir9+SHvevLjHruuUQgitj3kbSVGo2acoYZRKaIJEvhv1QROv8+B4vQIDF
         22sTLtD5LVvL5Z0R3uS11YO59ggDCdePS9908EASL4ZdIVRo7UFV2zZk4684V45/jvNR
         gXrngcYpj06AzmJM1CLlz9QSeqIOcmcZiQgxSGRZ+rT0Hfx0XelDaHDjX1NL1h29M7TU
         JEdJBEXMKp6omtbQIi+hBzQSX8eKDt7xXP6bFrZqlNOH7PIUCwzuSRKQ0ugWBP94NSy9
         lA6A==
X-Forwarded-Encrypted: i=1; AL+hErGrb8UEO1o/zGxOnzRo7QX5qTTr/YH+y4bcCtccHkKOUV8TRtZ+xn6sY1Ko2G2aGxEZmuC2kdZZR6Ux@vger.kernel.org
X-Gm-Message-State: AB4q+uH/BzpQLo3owtoxdoQM/ArAMAaaDQDYQ6w8NTKfZxK51Y7Cgn68
	56X0YoxRVXgAbq9eG71ufw7gB9OjxdWcCW58H0d+p5u3nBGwNr6pfXkKCW0096w++cOydZdDumo
	pss6VuSfFAGmLyult7LsJhKyrQ8c2fuuwRvKc1HZS+UbM5ldR/RkO1VJFQ3/rq0yh
X-Gm-Gg: AZFdTZdb3UN7eGSNaiH02tiLPFnwVhVqvt8r+TZKlmvv9224LBycruVwoyqE+Sj1j9/
	abG7L4bG+Ipz1iBd7u1tLW9ODKX5uRYeCp+qsvTrWqmcHJMBH0LD8lT02hXb7I5NntHOr77EmL1
	vPAtPATywDnBlT54tVROfsDlkJLOZXoiaKo0/bFRtQWZmInSdeQpU+5jfSJiuSl5J7+QprCQGAX
	mRWRcKupuhmAhJ9SU3QV+1BKmu9LCE/A3I3rfwy2zqw8ZZjVswNz+5GNRdDcHcTLmZWNtDx432F
	MAAJYPuIpj1NjuJ5l4PqhXF5fonj/WBbzLDW1WFCT4OSlN28tD2uNcTs1lBbZ7n1Je2XNaofI+1
	HNge51Urx/xiNMi4rPvZeUz3EKfHoaaj/AsV7n7/D4HT/YYOUXv2doUx6C0cT
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998710137.30.1796734711309;
        Tue, 08 Dec 2026 04:58:31 -0800 (PST)
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998689137.30.1796734710614;
        Tue, 08 Dec 2026 04:58:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm39787731f8f.9.2026.12.08.04.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:29 -0800 (PST)
Date: Tue, 8 Dec 2026 14:58:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: glymur: Describe the PCIe thermal
 inputs
Message-ID: <ll4whotyxsawsq5fcypcjg5m7sbpg33grl6uglexeiqyqhvg4t@oduphhhtefj5>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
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
In-Reply-To: <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX7iW6ufMAs+mG
 CMq3boZxJd/euIQS4N+N/8olQGEGLtqYlZSQTFz4dRrqauHTZx1Z27Tt5AybZF0UKNk2AVS44Tb
 eZ3KbTEIt74ksSYuMJvbX1NPqMJWFmI=
X-Proofpoint-GUID: KdDFCfR6kfE-syZI5atbP_KKLfNuy5zE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXx0KUbalccZUi
 ybxhI9mkmJ1Y1CnFIRai2uADx2VrqZqvzUwe/Z8mhsXseqGgDUDcfbtPAqSF6hmADVMFoblzU+K
 mDuJtSjZRW7Ecxip/jJAvOA4uqTGNshDkhsRF55E7BXBsOT6zG0V/6KyzThBh3XWM2/bZ/+Iw8b
 BZVqeF69Xm6P9Rfe7M6zaNKVHJxgs1T7zgjamL0Ckrq5JsYm4x0jknOMOoVnS9NhhOkuDncjkEW
 TQaPTjLqKWkYammDfo8RTVAibMCU+gaFkJGctnLDGZlONoHQGg8LXCTCfCl3nyo0AERLaLQXMMb
 FDDqmVn0vJMH9WJLQn+XROWRPsvBA4CY5crJcNORXer8awt1sQl/ZBuh0kIwQS9ItuhlLnGtGSV
 kVWIBYhrjHYKrz1esTgL9lRHo/FkKn+ftp3bWDhaltzCxvZGJiMzWDL6HogJNeBkc6MIIkvS8n1
 TyjnyUsh1zXEieER1KQ==
X-Proofpoint-ORIG-GUID: KdDFCfR6kfE-syZI5atbP_KKLfNuy5zE
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17fef9 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=TtJGJgRM3qr-9yLlEbAA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-11-25 11:17:44, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Some PCIe PHY instances on Glymur benefit from periodic recalibration to
> compensate for temperature-related drift and maintain stable link
> operation. The controller driver triggers the recalibration with a link
> speed switch once the temperature change on a polled sensor exceeds the
> defined threshold, but for that it needs to know which sensors track the
> PHY temperature and the drift temperature.
> 
> So add a property to identify the relevant temperature sensors,
> 'qcom,pcie-recalibration-thermal-zones', to PCIe domain 5 pointing at the
> aoss-6 zone and to PCIe domain 7 pointing at the nsphmx-0 zone, as those
> are the zones whose sensors track the respective PHY temperature. Both
> zones are allowed a drift temperature of 25 degC.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 65a398c0a992..6fb254abf81a 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -3127,6 +3127,8 @@ pcie5: pcie@1b40000 {
>  
>  			operating-points-v2 = <&pcie5_opp_table>;
>  
> +			qcom,pcie-recalibration-thermal-zones = <&thermal_aoss_6 25000>;

Mahua dtsi removes the thermal_aoss_6. Do we need to use a different
zone on Mahua then?

The rest looks good to me, so:
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
