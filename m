Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288672;
	b=skF0XiQWEnBb10C5fxdcQjlknUz2/C5hip/b6wPFeSBtMyWemVHf66y3lpSUhgVEZwy2
	 Z5wNiijoOBcRHqqFRhJsmjt+MbT9HZBO7J+gQu3DH7wLWs2KwwkRifFPpblIdvufC0hOm
	 zPXzz97qq9R4btavsSbbvvfAXX1FiTy/If02EkTCXv3wm8NtvExX+5bZGHspLAPGVxyMw
	 yAPELsbq5uTEy4JmklfvyLsE26fWPfajlAoMHBu6GB+vTBDzhQeAwC3nrePkeT/VUj7o7
	 R2jwjOWBduVvz4vmtPTbGjrChnyIPAdf14yjBOQu0/9/BvQP2jNVyBRz5NKl7v/5CGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
	b=WCdYwyu7hClvxEQdUaE20zEMckoLj1UclS7mgndQzDlar9fsADAs37RC+wUhxnL3TwFt
	 foXny8Y8xlQqRAgHveNsWIcZs3d7uJv6qtS9WSPUmKu3ioP99ooxVltWkZ74wogx86hql
	 0Y0dQP4XC1nB1YHed8NPy2Z7eNOk7J30GqdtdmjXFJJh2mywapOAKLLsNsv7JnlbGfVVX
	 MIGszqhwcSHoJRZrKUQIHgDLCbD/Vb585xFbh5iYyLTWqR35CWfHMTEW0jtnApGzgojBz
	 hC+PHFFVLqcfSEAlmj1NBp+V+wpZRMfdubO9B/z9PYZL3cbZXM8f3VKNwZDzTZ/5iKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JduLis4P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ech42/LZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53607606A338
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53607606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JduLis4P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ech42/LZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B37mulA3263681
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 09:04:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=; b=JduLis4PcRDDjUmR
	c2Pxs3GdNCTkSovu+vEngbY4LyzFXxMj21tWZSirEhhFFdauJgKUEDhE3sYiLJ0I
	Ihrampsn+rHT6YID10Gxd+KnrqK9FfM2uMvwgqzVaee/m/0++ko4x6xOWvakHvjw
	cDBlwZNxUJ86ojLWY5EELvZoC14k3cOlB0cr18wpFTqqYANJybWtcVQ2BDr/Zmdx
	WBSwrVdpBDKuPtJIhufQlwFql3IZ/1dYaPqjZkyQDktW3dZTt3ZZrhKbPfBF6/U1
	0n/JQRRxhZ6lG5bLU8DWUVjBcnqC7onwbpq/xNnuS3r3rncQMSZu/VRB5EZpy4ab
	2dfElQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98a3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:04:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so2082286385a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288670; x=1796893470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
        b=ech42/LZuwonqGefxPS22AsdP0s4tZRnD8jvaJN0J5N6UY5ef/uR7hnGcayzCPbRFr
         aT+Ss2nmhSoZuYaAoAO/gyQiN4Z0RVEWu+6YSafRuTA22dAzjSFSRX0XThhN5s5opNwc
         7nbEzB9GjFXOm6qSFzB7whOPN/+idF32eyVheL4MKbPjSMW/zVuhxxnVUlz/MO88u8w9
         5QaMMcNn+AVzC3F0KbCr/hh/l18kxhexgdzRf/ctqbxnc7QWSxb0B4Mknwms2VDdBv9x
         zURNb+xlfCKLR+0qp5UOP8MCTJNbDF/mI+/6ddpZZztsVRmaOlv8gkn2TtzeCv4rRNEi
         VNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288670; x=1796893470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
        b=O7inMlngrlGbqYG72LjlUyM/GCX+W+KON1GgHXhPFvu/sWgQnoie/vfbhP0444NRgj
         bQZm9uTN1FLWJ9teFtg138k1UHH31bFGFG5A9XD7PPF8+OX9qU2YJdwE4MWZebzCRYlv
         Bp/bVM6VNvzoDOuDiO3rzCrkfTAVTsx5mPHJcEYvFMEeFijWPI+4WZJejCguCaMQ8+LS
         oTHfQZMqcgFkMpprbl9FQniF4sTBhtQydErNaskBXxhmYmQ8mH4n270uIlnzOOaZzGgp
         EVkMEM/e32iMWnFQYr8PbjGb0zhQjpvapVWabWY/gV38V3iRk4coMWmkh0Im/ifyxHo8
         p/aw==
X-Forwarded-Encrypted: i=1; AL+hErFtXcXVRTS409xYACdZLXSAdRV9ZcG/86M2FUoT0kO8e/rifjdB73dp7iae2Ul1PKgJzJHILaz31obc@vger.kernel.org
X-Gm-Message-State: APuU4Z8TuZ7ojam7LZ2lUbzTyYohqjBZICv76bDspRcEOvO9V+GA2Odq
	5Zmmf/OiUJiYXgPbCVE73oc3RPaKzPs/OGYElEvKA8rjsoedbyIVnTC3ny6dYCVSH6pYecVLsQx
	ZTWGsSlS/204+BLT4Bb0ycxYGJWaRJaIaSUGU0VTLq66rpzAHxth+a7xiCjYuoyT4
X-Gm-Gg: AZFdTZdoTo4+2C67QVaowOUaIDTMTL8L3za/2DiV6kD23B889HvDybmdNCkvzDcnksc
	9i101/D0wL4DiZKHGy2sTwI+dBTDVHD4R6ib4Eo8+NNv2dnTpzTAk1MPopRfZ+w3qfGvB7TLcki
	Jd16Pmr2ge0QBoEfs4G/LBlGQ/nZwaggS8qv+3qj4vwXGiCjj/rO64ghZBbCCSRVf2wRZ5V8DDT
	5U+AO+E1fZxnWRd0i/zLxKQ3tdkQn7fqQHN2wjl1hK1clIKylDJqRZOGenUhIRpMh1XLCqW9pHf
	DknR3s2dQ/+eOItbeWlQ5TIyRUFKGEmhWbsCqtG332y/uxwUqAGUqMM5nrigRoDg8D3URLRgJ3S
	zAwPsY4vb8SRUyFSAi1dm3bYrsp07bhwonx7/gEJiV9YZ/mi3Wq3D0pYwoOEs6mgiQV480BFKns
	e8m3NMofz+/jJu8T+ER1MaIrXXk9F6aeiJGLmx2zvgXg==
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7925576885a.4.1796288670534;
        Thu, 03 Dec 2026 01:04:30 -0800 (PST)
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7925473185a.4.1796288658503;
        Thu, 03 Dec 2026 01:04:18 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:18 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:38 +0800
Subject: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to camcc
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=930;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=hw0zxzf/1xzDeDl5Y3u8agRf1bz2PCqEVVqN89mjp8I=;
 b=v2IYHIMxHg5t5/vz4T+kWLAmEOE55/pTbwaYfvneTyjNeHDYexQr1UvUGxBXqqYbr6dcFEQg+
 6++OQ2FIM9TD0qvBtXrG8seyYdyF4KauFg0fVWu318ZvOER0sHCWLC3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11309f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=uBU3Tko-eBge3TvO44AA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: ayoCPU3yxeyGNWdQrwcGf9JPUxoEmDMN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX7N/y2uY2xMOi
 2VBZFb95WoYxbzZ6yzhGMDvgq96ZBBvekX64lx/GD5yb+a7Z0j7FJv9IcCA5iLMM5KRXNRNO0Gq
 2fD49wmCVWK/r9E0nyKDdMTUjQkKpf7zrkro5v/V5TcFk6BF6Gtq4XZ2anbtlyCRuIp0SPR1AmV
 KytqCM6RiN8wNsDpJzvIcTljCnwLVzbxigkuyTH/64R/iktdM60NRt2VxN1aWYrG8zGaaVDT3/D
 r/LbseExutvKpM46oEJsNJi0lrmo92u2G2jKvscN0dLyrJK3Gjw1n2uZKEPhVnJ2+ZuRgyIKtxV
 f/B4shhJKMd3a+Xvvoem7OA1OheFCLvfnIuzgpEH3Ejqm9SdMSMAlyfy540zDx2KxcBxL8Yb/NH
 mqN5LqEGzhyr41tcRNpLYJUzJV6v3d8Kz+TfcVlm5FAcTtt0QDEzc4UArlIH4nYo9aG7cphGqPn
 T8BeFGAEyeyAxXB2ZSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX0CnRlfoE8l+I
 8Fzme4O3BzFxEwTAzLo8ZSxC3z2Op0mbvjjCVAwwBE1QdJbEHNU7tMBR/gzT24N06GVcSrMtmo/
 4C1JCuukipCK88KByN+d3lDJFiuz+gY=
X-Proofpoint-GUID: ayoCPU3yxeyGNWdQrwcGf9JPUxoEmDMN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030035

Add the interconnect path for the camera clock controller, which is
needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c025fe6ecdbf4d17a785d1532ba09e..9d0eacadee3fe72283219b630db751f27f61897c 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3456,6 +3456,9 @@ camcc: clock-controller@ade0000 {
 				 <&sleep_clk>,
 				 <&gcc GCC_CAMERA_AHB_CLK>;
 
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			power-domains = <&rpmhpd RPMHPD_CX>,
 					<&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>,

-- 
2.34.1

