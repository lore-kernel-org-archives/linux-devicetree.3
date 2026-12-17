Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513928;
	b=ZRjAbkOraK0/aMHfkUblAlyzXi9nX5dv4I4B8e08hhg/wShdkwx3ThmWlnzWZtA3VejJ
	 EhU/0urmKY/ASbexSxDKbdJFlwfPB7M0R/474RsCGlzPSBKmbp+kEGOkxYwQYNRvWm7Ps
	 FmHCMN+qiwn6SY/KQI6e0lB5G4Z1P9N2uaD4DpA/+1Ur8iLfxhGIZSmVfKg2DBtqv5Vbh
	 3m104Jm0LhvaQ5MNavHS3c70iWgTaFkFn1Bz8G/lOIXQdkwVQXkNK4kGHl6IBCenQQAY4
	 9S+lWprudgJBACf0WQiWAC1URWR4zaZyv7LhfD/pHK617P5y0SrNFyFkZHieTjsU5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
	b=4+VUCzpmq4L+1ff/OXWkr3P42xgIB+Da+5U26w8JRNvKrPQeSfB/1vQJhAjNnygf0RaP
	 wbgX+1okITaHxQ4FASFQSC7VeRCq4cWZaruMlQyIaIAEmo/i0vQQyGW93p8sn9AmCSXCo
	 XQFq7sEkPsrhXpTlLq4b17VorDl2lB6RTNTWdHnOHfdNW5IV05fIpSSNNTRTZGdulO8vM
	 S9a7eBbzd9rZlUVQ1at1TaFkmciYHkGhApYhQk1LqVg1NgZI2iB7tqXT/mJKh6nr28LRM
	 wc1jeY9C9iABt+Ol4eHBLb2wI4DfqtHukKJAPfiKzLg8z3CAz/A9bvo11NCpCwtIrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMzfQ94J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X7Xp/Z6E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C279606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C279606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMzfQ94J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7Xp/Z6E
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQdYk3463520
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:25:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VqXHkRPDw/mMznIfr2ZqkrqD
	ZrzwgV3klEMxTwDf2CY=; b=mMzfQ94JmOdr12pSBTie1qRHCNopQ8X6aEUBo7h9
	sXnaYOCOQ44SvdOMqziHZAgSjtLdZurUP8ujsDDr5WM/osHfkOb5fTUHRWsOQ8yx
	n860MqBN567F/OBPor7ky8GLwuFxCMMa4fblUHs6yPy9yiX52sXPzZ0bPSaU/rww
	C/jROwIFcVCoxgzdLzYZY5Rjt+7TquO4Se/rjACoH/E+/XMo6qrKsGulJHK9asFC
	uWocVOViJzeQoqf/qlZKyLmh4m3NXYcDSGZZ8uN/vcbpXbFK5+wu1VN3nt1Z2sZ3
	JF3c0Im1qNOHGcU388ZY8IGLj1v2Yj6eULwUX9EDpeXOwQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgj8t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:25:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so177789685a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797513926; x=1798118726; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
        b=X7Xp/Z6E8flvojkVlYZLSe8QQWdX0SysVRWiUYMrhBncHYkM1ds/MMsVsN4lWA4j1u
         gw+Gt/Mj99WnX+cFMxKGMZdvBXpJvKzm/0x1o4X7rqaXcz/OMF7Il2idVviiBLUsl3o3
         RMR4Bn9TLYTK6wAptium6Gcf2jM2cA1Kmy/TclBFUfcnxgX2WJqVdfMJf9VDrXFgqWij
         7qPxIqmjlQeEYV9kUuENdCroVBYD8UX1NBb40hGzMo9fUtsfcDR9vdsjxcD6Icxo2Gxy
         yNy1DRCJGBMTOpVKH+aupg5MpQTgteaOYCpAPMnLSZi+KK5jDGbXxS/OJ7pE/2VIUeNE
         Txag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513926; x=1798118726;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
        b=t4StEZZPDPjcZaE36wySk3iOAZVaU8svAD7n3AK8/45FR0EvYMSiJeD7lxmmgkXCiq
         45Bvp8HCeYDW4ZGpFwcxU6blVOlKGQJ0Kd3hQmFMxx5XZKmgEXZeHmsnr3KYG/godjwU
         ezbAPN/B1zAYL4/NMhGW5tBTtx1k8a3EFLFiNR1Re2QX5jkm+4/nutlfxNklTZh3LWwv
         vGZS0J03zfE13SLTfKTZ1Zl7i3U7DdC7pDgySQQ6iklWvw4/G7HyBFHrFl5Wh/eAHsKR
         jxhuhJxhtcO/sakaOooZatdO0lZDui7ECgxUF155HxwZGoddp9eJI1/b0Hx8kgfXhjD2
         CFew==
X-Forwarded-Encrypted: i=1; AL+hErHNzuBGdmpV3O0JcZtJlNEr3X9rDUqKalW5MXf1KcbY4YWWXvGu4Qlj0nx6HcbxG+ZxjrIrTnbkNofd@vger.kernel.org
X-Gm-Message-State: AB4q+uHsDFSFv+SSI+0zuDNaQQs76i+pennheykMc7GsTa9DNz5jTCDD
	9J7Yffsqj1dL5SpIOUJ3ecIAkERO6jOONqFfWeDkJ9G6rMCI/GwP/wEH1YZqitlsXGqgllC4XO7
	cHsmlGou1TB5ai05J90AryWyQv05JaQvXSzdzV3Ny/NDq2LZ2XtK1+PbkBrgODtU4
X-Gm-Gg: AZFdTZfxCXW7Q3DhGyaL5PB/gGarzH2QJEQJkMuFAZ927zGS0CoND0CyaUf200q+9XZ
	qrxdQEvn7lG3WnKC8W3P2s3AvR4UySXz06WJ36ibs6ExOK07qr7sm8w7+34dXP21pdXo8Dw/va+
	P+CcszdPLJGrkh3qQ8ebpWlO8CpBWmazloDQNgCg7oFZV6qcYK14TpS74rGrGnSFEIf59gL3Lvt
	wHxlfcBrHeGf/Xs9L5VfcnrTMamwmOsqOh3NtaUdBia9x4hi2t8j5mB3ed+9LfyAz3aCAOAJn77
	QuPUS0vill+RVkGHbJ6483Zy3uKYmV06YmANKfhxKIvV0yiIVxaKlJ/1K4XQn8w8L8L13bTKnAV
	uiHm8okbj5zcr2ah0S8EDIRFqMxNTGpi55XajTD+PAQ9o1xpsZ2dcvpfr3dsNZLuApP0/4RdFmF
	8W
X-Received: by 2002:a05:620a:7109:b0:94a:847f:86a0 with SMTP id af79cd13be357-94f11b00778mr311391585a.17.1797513925522;
        Thu, 17 Dec 2026 05:25:25 -0800 (PST)
X-Received: by 2002:a05:620a:7109:b0:94a:847f:86a0 with SMTP id af79cd13be357-94f11b00778mr311386485a.17.1797513924967;
        Thu, 17 Dec 2026 05:25:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm306021145e9.15.2026.12.17.05.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:25:24 -0800 (PST)
Date: Thu, 17 Dec 2026 15:25:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
Message-ID: <cowfjj6fqsbsgn2clpslgjorgask4fmt6rhwmhmlx47ekqgrwv@6adokmpdoakz>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
 <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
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
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
X-Proofpoint-GUID: ZimXIlCvNOuUl2jz7-acMlEKHN0BEtll
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX5KQwHBfTWUe2
 6kxp1sv6kzTtzp1g532UPEIzPM1V7TX/vwj+uqGjis7uAv9g7ksgMwwqW2vf/gso+k1TIpp2vmY
 tAYYrpoZ5kU0xMYcraqDjB5ofyJVm9XFbAIyzLLxk4VJcAfcZ+YaEdmeZzwecWGQOvRi8zomDFk
 zvdYHY4UjzNHWf+pi+JwLq25HiwREnnWIputLzNWNX87g4z1l773P4uTr0Ux3AhCErzyM3eywW1
 j6ij/H2HTR9YRZFv7EnsmgOedKvUD88FRtT5XF0J3nxFX7E/GILRaFkP6EMXlnkKAHpSmXeE5vL
 5xNFUpOQGHP3R1xjty48jJHzPD7TEeRMEdlHCkoSOc5Bj7EEJLqfyid/DjCoQ/3H9wYLxnbYzHe
 /NTPxCtkcTXBjmJ8y81YlrOL1WRqNPKvGEr4WLfx9WxuTxJgdNmHLSAfx3mbr4aq3dZnFCdc34U
 egBGvUmKO3dCOgpxeIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX4+Ao9nrGNwiK
 C2rd7MDixM+IiUqswfkFZq8ZSjDfTd2E+30PZSzCR6LgDE4EYe9TPcN/DYGX+PMYv2JhtGD/AIl
 3at6n8AkcAD1stUxmy3bJehPby7CPgg=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23e2c6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VmbudxjlqgfMiwqeeWUA:9 a=CjuIK1q_8ugA:10
 a=3Q3lADbaBCgA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ZimXIlCvNOuUl2jz7-acMlEKHN0BEtll
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053

On 26-12-17 10:37:47, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
