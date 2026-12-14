Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253068;
	b=j7RUn640vFOnSTycENp1EqYhb6WZ/Nb287lBR209gDHuEp6OFgooa1eQI514uyOc4siA
	 p7Kz/GAhP7i3leAiF5DpYgM1S4aeFVb3WBlLK/HJ957vdCTbYiQXcRFiyOAwNMLCcRhkc
	 /lnYCMWLAR8LTrryR3BRD2PEYdeV9AsXTuF3CJA3DtGbyaTNT3gaasUZfA16H4TCFx5AC
	 nigQ1immv0lJrrmHpmCGJVLqH1xts/tvs6HKWE8GRJQLn1GgtlwpMKfr+QSG7/h2kTG8U
	 nUtBgt2KCbjKM8fE05PROtASgQWHqGHlLJvDuOlg8t9QoHAXyu1YAcoDARoRLqq8oEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
	b=AZVJxf4sqUaYMcWHUN//G+aDLS5APXPSZZwTpispcgwJO/SxUNE7xrZ6UCiGCOHN2ZP3
	 cUkE0KceyXovyf9BWmCgfcWwZ20UP2ZNQJqMI/fc+6Bc8wXplK7jauftl9e88V8R+vz5L
	 HKXSKJJVbudVjF8w9MZQBNKbLDAS6c20O1wlG6Eznp1k60PO5jj5TizaXYW5FH1DhYXs9
	 /XnPDtw/fI+QSGZOXZmG/9vGEjrxPZMOXlO0FmMk1JLSTMFf5GaIw9Rl74joNUWhS9VkV
	 gO2ffRJgUuN6vcp4yb2MbSOyYewh+YIQTlsIcITV+GeVKY/r2M8G4g+COIo03eJlEqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaTvqytM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E34606A338
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E34606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaTvqytM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHL5q3307677
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+Bj+4evNLXg6oOEDAyEZe9pV
	Pb7y9gPVHdrlai9+Rjk=; b=FO4bRkVIv2aJMeEnvzMRphbBkrP3KLrCyy0HjU+Y
	uOupObGJUiOKJ64OHsz6nijuNNixxymZLFZZtjKyy8PTKal7SA4SLh3t1uUU08SU
	fNww0SlgWCdmxyAgGJ5eXav8pfmaXzgdyfNlocVugsbo+6dQF0qaFSDsyw6vaxsP
	UjO4oNRTvdWk/ruXbNxXpzPTvOQmnQr2C0uUa7szwKJzpARW/KwkjS7BvoDqDJws
	Z1U8gD4AO+qNQTR5qLv51DtoarG+oF0v6rV5SJ2xpxBTnnn8AkwAdQv8/lOSY3LS
	U6XCGb6sIYfDZXOITNnpHGT26Cil+cZBjNFJlGCZubMJ4g==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98va6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:57:47 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f23c7782so52745746d6.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253065; x=1797857865; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=iaTvqytMOQuscGAhndv++j5dNV2My3b1XyBA7jx0lVlqvU3+NCN5wdfKR1DsTkSgym
         30Bd3dnRcWkQ0fT+mGxXHMVBptn7Mf1+faRtNxsqehF45b6uhFirajutLX/r/aXd6R1A
         KaxEixh49UdBlm3fEH5uN1f7NU8M0UVOmhhCApyI5XDPnpjvMH5w4Rl3agtklcdSL7js
         YURof1Fw8uFYNnlHkxAh9zz+OWh7BG2Lf3yL1aUxAA7ZR0zJEaISWz16iOzr/4rBHK+5
         SK35b7k4nr3abQOXQnotCqbQPLq9FPHrm5xQ/u4uN17SP1x0cyZEB1oMWfaJzhMg8+Fr
         3dVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253065; x=1797857865;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=O06K1pfWH1nbp7tHOWcIZpWnpnm1n4j8BWWLvjIZdsQJuOjq+r9iX01oyJCw6thLBJ
         uTjEQZBGKfvj1TCbwrade4dlOlQ5SaiVI3M5MCXrgWGuI3DhYUc8dw07vI0GX3G1E3Y4
         i5DKUfCnF3TXPHv5lI75Yq1+XoSaSR8VzhgPB4VDl8vlfJifHf2UapJQx6wvpX8IU1Op
         FsGL+lNO6x61WQZ51N1lVFIgiu9CxV805oDE6+uHxRKTpcOfDzVGWCpARvPHyOSJGMYX
         o6gXoaIvN7dSqePFN2cs1gP3sU+sNKyqyWDSZ5IRwekePzcs++UvTxc5d3BuXhAtnuVX
         5bGg==
X-Forwarded-Encrypted: i=1; AL+hErEidtmfs8babJUVWM3CrgmIWb8C1X9/Y9UOAZc9quy3FYSvFFCB+zN/Wg8NOk9hY9wFh4o1qkIXiskB@vger.kernel.org
X-Gm-Message-State: APuU4Z9Sudtsm45YCmvOtzrpMUFNEZZjp7oEfoLKOnWbauG2qH6N8ab6
	syXDXUYzOaELWD6rpWAyknVlNVWV0kQp/LDM9DXO2btMVLTOkLkSjQ2V/4dirEuE0qD6Cy5QkFg
	PJEMgFB8UGRb3tgSv/qIUl6Iao1exTbVUk0OFWAh27JrcM0lGtgmDn5u3KRlzV3CB
X-Gm-Gg: AZFdTZcPUVbKX5vXFNH0uap5vt1g2FRem82B+rNm6ZFT6DSSMjt42nxdR+qTJfUow2H
	y9nrW94ZRxjsfjw5RKWcTH2k6CkIsb8vMEIKjXB8MGHyNJ7H2Z80lfTc+Job0mPz2hoW//UhVa/
	r8BJzz8z7uaSWmxtOCJhVbrnzRGtHilj2vcmysRQWRdMs6JjkQ7gUnFC6uCBdbPdJ3aApMUyaei
	TozbMPbnW+yr6vFjoIaTBgyUXDMy0RwyXNT0Qx3i6XEbjNUYrteWt8U6KxrvotMRI53KJ3qCRdD
	LeeOtewL/3MLgylHdPqVS3GJnJwTutriTdQK9mjOA0UKehgTCkQVw41zZ2r4ydHt1lyIWc0NFSN
	4d/U3PWIIKeyA6uGABwcQ29NUAMb099W9nnTM7SfOjMBtyIOoDmw/nmdjX0Kck2Y4z++JBh3kiQ
	==
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61616291cf.73.1797253065289;
        Mon, 14 Dec 2026 04:57:45 -0800 (PST)
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61615961cf.73.1797253064691;
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2612easm10396132f8f.49.2026.12.14.04.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Date: Mon, 14 Dec 2026 14:57:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: maili: enable iris on mtp board
Message-ID: <s5qi5ivnfrhzktcj6vds6eeyvaca4w5vm7hehieubysfobah7d@hwatp4pl77ma>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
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
In-Reply-To: <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe7cb cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=PFFbzcrH73eprBMZM_4A:9 a=CjuIK1q_8ugA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: W7ixT0gPrXP7XfiaoHqCP2-ujV5GkxlS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2PHMKnLrsqLB
 MWG1Fd3Dcs+zGaG2GIzVnJ0jtkOv8wEiWK8bdNixKYdLJ+XtUbLjJxhYhhnDPgCQxHxh+7VHnyj
 iUTT7QDXcVNsQ/9l/ZE14+xPuuEuuuDZDV1xtTnhH+kILXHiF6pOxqt3M7+uuBuIAeE+ijvNFyT
 qaRcoXIUH0PfP9mMqUN8+m4l2JMDIt3arcScE22ycxqK24xcE2aMS3v1K+fQGXtj6lSXJxCHArr
 jIAMAeSnay+D+7BMk2kdPafh6ZRynpl40WAUZlZjQc7j2XYoTjp7AeVx+YkWZCCoubpGBtxAa66
 0Sp+aiX+Xii3+AVgKTmZ8hhvtyPLY7w+GzhjM4UFSVnKrUGWVVnFp8S3xF32bp/Yd/bnGbp9OVG
 TIppb13h0dt/Lvk2MO4emYZUtQ57gwIt/J+IV2qDeMuNJL6zooFG0VNcD2LVaJxJKiXwGA/MJZ4
 LNLvl5NqlvteL5/Wq+g==
X-Proofpoint-ORIG-GUID: W7ixT0gPrXP7XfiaoHqCP2-ujV5GkxlS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX83Eg5KKsPCXP
 qg3GtdHlQGLuctFluqaa9yGEyzQSgy2MOnTX0NYGrfzddJYcC8P2WWHXpSIy+WpyJrTPancAJNd
 AW3wSAxyVuBOJeHxV/NqCz5dogVImek=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-11-19 13:13:28, Wangao Wang wrote:
> Enable the iris video codec on the maili MTP reference board.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
