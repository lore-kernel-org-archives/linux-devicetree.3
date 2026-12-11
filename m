Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994333;
	b=wJq9hRvM8043ZU6XGjY8L25hpWjj6JOiH9ujfDPStTzcm5Ebn1fxlWz2s16h36eBIlNb
	 uo0mE7l6eKqelUgzOANGvHFud9+81M5HVH3rUHXja+HtoDROmP2/ysHc+f9Q6sL9RUn3K
	 sOKG1USkoIfOpinxxu5LQdnyJRSsMb72x20xC82e039QSnboPA+xV5DCzgUCGwdFjXYJW
	 FPj30+BHcDZ3G8jVgTS8cgX4V1lfAH3sh6D1fMP3WzuxAwL3zX05m05Ql/jNtWFzoXKlu
	 9kcGXNYsv16NE8eNAr+uTX9Vk34T2rMumJK0MePZiSR+VVT9AqzlzSkoMktY8wgigzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
	b=OugG010JBbAmCQAhkrRhdh4Ch8/TJ0r+BMIKiHqJ72woGPL/2dRVc+r+4K78hzDjkQn6
	 yd/DpQKWwMeew372MViU5H8cdFpAGCqmJe1RgivOzIhzUoI9cgLc7eFz/1uGvTtHj3mXj
	 mk7CZ3ANTZ2y5qpTYxg+rQ0SChOahqMEZCQRVnQHt2t2PKqO1uu0sB6CJN14Qp3mJ9zrA
	 HN/0PUsfJXzV/QinYbWCDzDEDEh9Qc5an97WmrkiKE1x1OPgcFvKyqcgLZWTlParfEq/g
	 6J1Zp6OUkK98s74JjDLj4ciCUZ09qCWk6iZhr9io2AWZ0eazcbbW1upyzieo03E+2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZwOTxx5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJxzrdcL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DD3606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZwOTxx5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJxzrdcL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8paH63882643
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=d6nx41Mfqps10C/TD+x2OlyC
	ZgD6Sz4p1yX1iMNkRCQ=; b=FZwOTxx5L/AqAaU6+9+05KXvJrybIKgYVzXR3xCz
	otl7kt7YEyPwivFZxfXT9XSB/8N98ToWvLSUMX3A/X0uoMWbjEuRvwlkXMgN5vVY
	kyAl2/skEdqeiQTguQLxSFB7RQ3fqx2pTp1+HU92wXkzFqJa7oRECIqakyJV/cR5
	YUUFn1FzQXK7T/HRL5R4Uq5QbmgoNzM3ImY8mRONttRxlXYlp6RmbV/vJ4tHUD0f
	AWeNjMG7IIxu/TXMb1qfo2UjmIQUSUeDoHVuVxBQ287BfP8QY/rG0eioSzD6u493
	MeJW7AqJTnt1P8Sf3XTole37usG81nKSdZraWY7lcbcAHw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1cxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:05:31 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99089f9591aso341645241.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994331; x=1797599131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
        b=TJxzrdcLO4PUsNekoQQ75r1wLi6VrwjxdCo0vte9qbJ02UOzeGjeXT4TMphmZ3EjbX
         QtDNDkrnBwhtqb9aU9OKhNHHgg2ZQ+yMeH4cJRIv2sr58/+4s5ym1730UUCxqH/t32CR
         MkluYaW2ITYZxp1R2JVfFZR6o7/VI5iT5+1gXX2b8QzhslfvmDdpRCdXU6O3hHqnNXVy
         T+O+LFYY4lIiOGVgb7GovYLRmsb7nY6Pu8Np+khyhY0Gz+uZ7zjCs5M5tycq+ZhP5fG7
         HVV8T3BTYQ89dt/6UtWFJImyDwL1Pog/vvaK4gqo+WJVybYLemD+UYR4uU1XCqJoWO7j
         xgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994331; x=1797599131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
        b=vTXLok5HErRa3vfkVgPisrRRB14h9PpBayOi/J/5hJibN9htAA1hJHzl3sMwD0ohAg
         lFReOy8J9tECqhEbaRpuCgbrEZMr6ol/Is3b8Im+eTmTdiNC1wfO9h0cIKQZYq2wgKMo
         +7wi2yc7zCT+ydVdUzJyjz1//GCzSPptqaQmN2UT0mkaI6RPCU3iXdIpMGuuGp4BdDFj
         djP2I9Bc25CxZEcd+JgQrVdZnQvdHYgJZIj/omE5/BuHUfNjuh6TdKl5AWABl+20QHs0
         ZDRQZt9/l674b8OFG5d8qoDsYznIXJr1COA2fqwXLP9ZR3C7tVjXFz9g/sYXo0EwMb8S
         K5GA==
X-Forwarded-Encrypted: i=1; AL+hErGMzoZNxS03yYgJhZo36zBl94ILZK2fowRwQVuKxVwKqCxVIboit5Anu5z2N+XnpmVKdD827hYXt9AK@vger.kernel.org
X-Gm-Message-State: AB4q+uGBLVL5JlfQnw+MiZeDhNfJLu7cPyun3USqhH6kmNqQfo9gWj5Y
	RMhBJU9TX2lsrQsOTvFZ7yNz+MrRXLQ0nYaxPxa9U6GU/0eGjcp9RaWkj1DYTtCapocessXX8Ae
	TucCtcnhf45WO9Q4ml+S9ec7Ld8PJHg9GIJih9yyZf5oAgdnwQyI120iF3oSYeI30
X-Gm-Gg: AZFdTZcakwRXb2/XmRxp5PKM+oirXFOzQXo5Bs5DP/IxN/cQItbCarXnbkMr6SkrKSB
	+BpsBZK22vSYm6bnhVo4s8r30wvWDccNsHeNDUGMk3kfmw3hYdhQbF1Tx/EpS9C21bO+PKeJ9uw
	qz8vcSQ7RdJQQq0WwQiitfzMNRhFymT/esa5/gtDmDQYsKCYTpAAn9HvMNwoHBFG56nwhb0m9ZK
	CKw9Fxcph92vFA0vGTfiAcz1HALI9f0UWvv/pNYwlNIBClFfiH8xoRjIw6Ua7Iv2cUD9QyLsJpa
	igYBKT9uc49XQsApV5DoCkBC3tWtt1WikqQ5S6Dm+E79AB0cNRny9xWiOnavAiyX8lFn0i9E24g
	14yvKODhpy8fCtWpmKzaDm7k0F+/z/yeelB8ANlPeEYFWAaIZ0jaKy2UXi9PfftVWZwjJIqkszQ
	==
X-Received: by 2002:a05:6102:943:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7db732087e3mr2090308137.14.1796994330676;
        Fri, 11 Dec 2026 05:05:30 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7db732087e3mr2090236137.14.1796994330097;
        Fri, 11 Dec 2026 05:05:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm59564095e9.2.2026.12.11.05.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:29 -0800 (PST)
Date: Fri, 11 Dec 2026 15:05:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
Message-ID: <scgkm32n2lt2ca7w7yq3zkavnwiffsjl4s2cbzqezz3a5upvve@chqwaq2bcxu3>
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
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
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
X-Proofpoint-GUID: A6AaRgL6ELEDh8ncpUiS0yYk5VpjoVRX
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bf51b cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=rMxW1l5hdUYzPf63uicA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX52rKuunebxUe
 u7pPSlok0e6jQGBy2uS3rJAf8dx+UO/w0pLcboh12qdZX7q4Dnz2aH34Pn6uDTSe8Wtwtact1j8
 6nYJ20FXsA9F98bj6QZeGXQvEWa9IxMBtQi/JB9vyRx+QCRJ1Ddon6sR1TxskRrVJLwFYiDskV5
 689DeZOh81WMF3DnVhySmIlBF6O+SVoHUO1DjEtDFwq9FKDvwzF28E76SU9dmXTnkKVD0D60TtS
 FJ4tefvmrBYgqrQejy8HTgxLGTjJXNQeIKMCAuxHkMsvpcEMJ1LGcn3KHM21rogvnlY0+GrSnur
 Du9aXdT3vMTkY8YZwaAs96NmOa8oXKxwQoW2zVOXVE9pVmX5z+E961S8uU70ZhlHQiI7DQ8R8Zo
 ISaiiXmA16BbNv0ViHXekop3LxQK5SZsH4QqNFwqFKF6LLfuAUSbrgQlD1T1an2R5rsV1+XGqd2
 VOoK2laarHv/OqDbpIg==
X-Proofpoint-ORIG-GUID: A6AaRgL6ELEDh8ncpUiS0yYk5VpjoVRX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX8zxvxH3h5C6Y
 oMhKp5wIYdPon4ZjrhMO8yl8gh4Nx3hqNxe1bsh4JLm1J6P//ddiRK5U1905IF1T6rT+0hoGf9J
 cu8lE0DHZ22bpxrFcsJarCkNnWHgRos=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051

On 26-12-09 21:14:00, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
