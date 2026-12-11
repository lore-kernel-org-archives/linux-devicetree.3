Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999808;
	b=FAT8D/8iTK4waD4XJC3pE4wnrS64a8YkY5/HEStZfjtiGL+YX8tBG7H1+Q1D2npxbDsO
	 RK9RJLk+hy+9Wx1xTsJJvmlMBIpW5j7NOsEgYWAt9UGAOZtjdyyPV4SUI8hzJ7bGh+778
	 n+3EDDklefnJzOZ7rHXIymEOypkg6eRdBXMOgq/ilYxvWrPIoyF7qO8KQiaDgprVJI7oS
	 7wiXgYmL3lR43VDeMuoId63AhbDTa95K1dZ+wukVR625k5MnH8mclOJlNVpMCsHIdY92+
	 uyBXcCY9KOX12PolwE8hxFaQitF4AneuMW9zpl9ank965qlaB1yhzZieJKiOfjN8TxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
	b=sr0GQ6D72Qf1fx0LpnMbGGzbu6714UXOHUDSZIPn0oEehzBt4oQJ9lqV6PxUE50yFtr4
	 /BxAGa3ZOofZWHawWOssLOvVw1TJUg6ODCLD/QnYW7LT+Wztk4ygJtUpKS/li98K68L6F
	 DGtYGWiAEayXfO9ago0B+tWmmFXU7SR+JwAR7fSZZ0r2vRzDj/BgMDuBpn1AyDM5UBi57
	 gy8x7ykYtqFcOqVBVuBQSuf6OGS+pzLtH7BS9SY3zW2JTCutCx14wwgriCwc/7lFt2NbD
	 GgOynXeJRK5uR3tk72+vqji9myvpV8GtatTMNC3gx3sCbnw2bqppSh92Azl+qQnE2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ABotxO/f";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlkkVZSK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2326F606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2326F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ABotxO/f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlkkVZSK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRdn3405955
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=q/jpkDCM/yz
	rZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=; b=ABotxO/feqFUjiMZjGd8vbBZDgx
	MMYLVBuliClYtJHxUVPSy7r4a3x54wnREKqOZ6DnRriiBoohgjcqNU9EXmX/7wBK
	5GYvxJL5fZONpq9RbEjcIe/6wPAj8P0/wl15ThhMI++NsqzyC1yjvB7bOh3ccMhS
	ERBWwRDaxI5lyMlqIhxTFfuMsRbCyIvbN2C/z32jpFBvqFjj0kbEP5X2d2UAzvCQ
	0FssGSwmvqVjh7k7OInY4lb9VHAv1/1dpl3YZuqIEnpgWWH5TrH9vITvJrbY0V9X
	g3YSjdwP+IWU6IAF7bABRoIyT0Dn2jxH33gDD4/gcg78O/CeAmlFVyISh3Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbaw52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:36:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so216555785a.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999806; x=1797604606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=VlkkVZSKnA1Wb2TKaojCgZhtM5QKH3EDsK6JpYKeT1ocMBmmFyOdCqKwAsTMv+gRqf
         9geB8UIXfODXdx4m6BcyYSQt2R42+aUf3dr28d47AR67OR6DvXpK3VMKuhTMRZvmiucM
         h8Es0TopNLdblclgE2FqA/sU55dpdEWaEYO1gFGvXwtvGgtALqAQ4oQMbWa0qAyXmBx9
         FNxPza/dESNsqTsJ0JsXTyCcFPEclq0hZ1O6taOtSGpXyritgs8yEhhoOYC4K0YnX9hZ
         WThw7WbWLpyJkFzHipxgWDjJoPhfRJ/NQ+I4DZs0w0VtfWC26UNPf3COqC3uq5eKwjqF
         1RSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999806; x=1797604606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=c5tSYJ+ab8OPc1MUYK6f7uIc/mZrpxctQJVySQXvcTINnu9S20vufHoDEGXP7hvLmQ
         ZymT0OSIFq3JmyzJpVIbtrUWVue+lQop4Asjw0NDbTBckQs74cC+g/s/uASCii04/Jf/
         S/tpO5L1eNl+p/oGgt1kOKjLji0zbbm6dY9Jt6T+XiWnygkAdC78l9UIareoj1kzRKyT
         LBDJ/jou7WlXoPvYl7K3n8EvgH6R+aK4zKAS1Xdi25XBAcbLyRfXnrGTSGSEWmXH+5Du
         Lj42ZEIjs+Ep/xPX6WnZtUQTR11pYuSpbpclBPDD9OWFk8jvsvT24DMIGlBa7FG4gLu0
         N+xA==
X-Forwarded-Encrypted: i=1; AL+hErGBCfgKdkPmEL4/ljBl1Mn5orLklxmPVr1b+E6b8cW73lEGy+p2Rm4etppbKglawgspdEmgB+gmrqAK@vger.kernel.org
X-Gm-Message-State: APuU4Z96Ef9aBsAiksqsjXTMaaHcP0EKYhiwYY2YYNBz//9uNDiVw/iZ
	SsPmW4byXVS/Yv43Lk3ZE7ntT3CtvX/qhJg3iABBlNmdI5eCAt12wGtGztZ4HE5VK9lTdrvjIdq
	yZiwzBKDaiq7ZxacWuI6jLUkSpZpDbPlJnSGrd2Aypye6+P26rNqHy25FyIri9uRu
X-Gm-Gg: AZFdTZcOw7ObDiVJGvHItYRKfh9N/0WQ1emQw4ei1g/c+RCTR20An9n6L6jh7Auer0Q
	J4IrkTxzfIiGPq+Tl+Sg2pSwP3RL+jgBxD0QfwQtsMMGxAm/dC/KtBAvZJZKLy665TfZbLahHVE
	A4YmgTJ/wuoa/45a42EN+MVe+81dEj067nmeL/cE4xPgkUNwnDFcfDPq62PRzT90NFWcSnTyz0h
	DH5vL8NSoX9DOJ78neBynRY1YAtD/jNL9VJ5yzD+qbGd2pZfMhpr6KidS5qvkOQHwPQxLaMfr+s
	rBObRfH2snRSmh6daDDUFx65Xsrp08ZL++r2mydxDu22+1Zf1W5WTrQL+0TVdurXiMua8kOWHeB
	iBiMeUIoC+QhdxGgbeWnyiw1m5BI8XPOqNkbloJLN5tLhQ76eYi81G3ugUkYNQCMc/Fnih1ybE6
	f+1m/3zj3ujixtkSytKISK5YoU1mXiWS/ZKFWNXWoIBzk1HTEbOIUWKl0=
X-Received: by 2002:ac8:5d90:0:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e991bfba3mr48434541cf.19.1796999806386;
        Fri, 11 Dec 2026 06:36:46 -0800 (PST)
X-Received: by 2002:ac8:5d90:0:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e991bfba3mr48434171cf.19.1796999805884;
        Fri, 11 Dec 2026 06:36:45 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a675cbsm568199e87.82.2026.12.11.06.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:36:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: firmware: Add Seca SCM compatible
Date: Fri, 11 Dec 2026 20:06:35 +0530
Message-ID: <20261211143635.1246556-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com>
References: <80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: YeVkGn5OlgF4fvXhsoWBfSJqpLeL5Isz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5dUMCpyLK29z
 HdNC9Xko+056sl4aSzsokgZdOQrBYVFMcIGqX7m0zTby0UbRHrl5gt4CQrRBUwNHYXlri1GWZFc
 tiEvX4pKQC6MEZ8nZ8nwp3LQyPwNvXMY+S/JkYdusJhqpRjE8Opjqn0sylMcRoNsJFCEEyJxZXy
 tk/dAoTMyFEhvjP/yS1lghovCwa20TPmOB75Sm7p7XSZm5pynvFs9TDvIcyG97Vi8r8YzNDdVmy
 uxW+Zvkb19rFQXYZcC1Eq2RpcPV3I2cZib5skxLhPcOqwYqOTiwNEOfEXVNHfSz8KQ+pLhg/IuE
 mlmLWwMxlxJjQ0nW1ym2gSmRVsV2EPVfRlfkfSOf1lD+ejW3dWL8dpbS90zFhsmfnBKKxuI2Oo8
 1+DerIH6KZVRtKMuN3htpDFjkFonQ7QjO4TphzpCQfSEUafXxzCBpxvhxDiaDDEhRYaZQXjvXmC
 6xAL+QlR1yHjNA1ROyA==
X-Proofpoint-GUID: YeVkGn5OlgF4fvXhsoWBfSJqpLeL5Isz
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c0a7f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=AkbIz93ZNI26Vmb_9L8A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX3miWCWxULgqf
 MjQfImh+KSogliHzpTR+hayDkMBHG8wYhxvdtCsHsXUnuvkDF6LhL4m2YzD6jL2hrs34TcDu3sv
 YBClv4zkLR57if7lqKeV4RHJyxN3SWk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

Superseded by v3, please drop this one:
https://lore.kernel.org/r/cover.1796846406.git.yadu.mg@oss.qualcomm.com

Yadu
