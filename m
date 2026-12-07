Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641141;
	b=tMuoqeHe9slONc6znSdDRfuoJlqo2LXqUQfelDq3vqdAOVSRw/oLxbkV9rNN4bMGWeG6
	 fX99/wpFbVkoDWpJzWWlWTnZsj9F/RJDbMiuDvwV15Mzszbqb35wwOAmUqSpQF9FKxaCc
	 Xib5NaHRtwgSoDRx9yvPvMVkYCoTLLXsi1PZdexBkUAKkLFUSZHcQJPIyIIa98wxhTqpI
	 q6goXhRFCrFeEbAWCKjK5BQrWHXzjukuEihrj9PHrMnmgtw+S66W2XknOVi9GuXMonnzd
	 2YjEfp6dVGGI3h8O/mtsZo/kG9fPAYr+/tL/3kwM+hqmVmR8XGUmqkFK9mSHJwIjcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
	b=hW6VkbSlaYGDIOQ/kjtssDEWRY0IsPyvxR8cCM0jJqUfAnmy0PJyDeHsMRuq2viND+dz
	 nj0ygolRpPqeS8ZPP+4lJWmV03b+aWIPrgVgo8df71AmALLcmCR5izDfLSB5s1+75MnTG
	 W8ygVIhHo/s/bSK+IoOIIb/821c88ftSmNjvQ/Ldl10jp/ZIWwkSd1V2CLluz9DliXPz3
	 Bh4Vdzcg23sblCT5uyaVDcROjM9aOa83+jyl4vn4oqvK32rFy5H3PEgVMh7iPOOQY8s3X
	 uL9K6eTQMMIA2I9kKO4N4OEIzcPLAf4GGKfHOdTEvh0ponaq6JE0SwX2PK+ixFrqQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPcgRDw3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHQ+rI0m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDE6606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FDE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPcgRDw3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHQ+rI0m
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APpm2069097
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=; b=gPcgRDw3VGU1gHg1
	wdi6j/RXHjBC2jvwuKEAte0bhWRPwDPVOQ6BjFYrGqxlVIwos3tOGujysY2gmAxj
	a3u5QJYYGFKp5wD6y7mNALpSxgK1dDJ7Kb4n6Xs/kBU7eUBY/5MbVLPQNTaKlMhw
	l1V8NDc8hR3Sbx/3MyIsxbxNKR0CMggpvVxp/1iCYbRwyiBfpLLHp7mNYOuECsxq
	nrT6J7j+4z6j5/fCTTTgzCf3DYpl/7IEPKyASrYZ1bdkJi49Dxw52jCITpnnG8YH
	8GWNpxLjGK4KuF2rs0mkaTwO1AyVYa6A2uEFr7j8Tt125I8juHrxYE4vgMCl/P+m
	NoPl5w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8get6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:58:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso3212146a91.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641139; x=1797245939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=MHQ+rI0mHr4eLTPpXF7wPf3mfDcaaixTs/7X+qcGDDrroY8OBjzDBP9CStYQl8G2du
         PY2rYvM6IW3iy9jDlvBfVTf49XK9EEWeZKJXNw0lg6ED7ua4qVr5sdFJWG5MISeQLeTZ
         oRlYx52M1FV5mmoANTgmTC5ihLlw7oCiE+Zv7+B+VGoOrBzP2GV1ZlACxyu/qk1ZjfO0
         04GsTBioZrr5JezpIf6ho4elitP8t6+3USr/n7fjGFHyknYN43xijg0TRKZbtbSDiDwJ
         r77B59MNlffxMKmhrBCa8QmCqafVQspO50qkGhJWKLBarXrfFLLbAAySWZ71MnGJRQwZ
         N22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641139; x=1797245939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=ohXLQdVahCX0g89WumvjlCkhsRfNFPb/6clLQCK2cbHNRFz20z7EY+8EAVCEsV6kAl
         fUmhFQhhH0m3F7HIZCdsxQiL8UNKP7ZjT+RE0cgUCVOyHZ/XvWkkZR+ktPNCyj5Vp8xi
         AXJllKK4ssZEL3H8vRsO0wGei0qL+DzUReBEKkmjGtXrjlOFEgJsQ0mUgfMkfkA4LC6Q
         xQ6LFEhKEcYjsexnVl7dsTAPkQGZISsAZZwFqnd4qI6hTPbEWU4aT5zkZPk4Y0gHW1aS
         AnpENxigNXv3X+rRU9ytYSrUXpBNQFFtbif9WxTKi5mHghKT3l1rb9BgJrmnwwTcU0zu
         xvEg==
X-Gm-Message-State: AB4q+uFOKpk1btCYH0hqPJ1CXXgZPoHQuGXNfe4rHvJzC9uWtJSsQHki
	TC0CcgNG2TxMo5DoOoqdXO3QG7G9OgVRuTCS+FJLrzqej/WaWLPsbRiiNbVnQH+ArH2LWkfKfmt
	B1G0eVGyStZfGSUL0ArOgY+8/t4maOWaMvXRPCFjeL1SVtEXfPYpwCTXHMpk/Zztw
X-Gm-Gg: AZFdTZcjIXRCSnaLgtQKffPiAobk5WThp0dEkqSchwKG1SP8qn+z+kHgG+9wnr4xchi
	iCBPgRKGU6jbip5JYjMl/nhzRJQF915mwqUzec5eWYXWpy3lo2b2YoF+COy+QwwmuHLQcFZvfV2
	vmVKJ708nEQdmFpo9cobxVG7q2TKE4Q6TkapIGalBNyFsJb0/QvxLVP0c3BHussgDol4/a6lHXv
	nbWG58lGKb2sxyDgb6tq5V8J7L/dIJfk73MnLN/Q20aYhu6HE6QPPooBM7H8Y8ewX9jsOYtWYam
	ERlMyUmpXXcX+hJ3SAymrXf/Cd9vKnYdkvwuiFNUtJ2npYAocmwxTJ0YDjScEJCEne+CNXJg5t7
	xIxVNG3eOfbnSPuwttmvnDDuCZnrUEcfmDUt+PHbiWu5/GVvF61yhWT+GeYokS4M2G+LdjAOjEe
	3CZZWBYOajeIoALh1i+7iKPSwjRlysW0sE
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr9752676a91.34.1796641138614;
        Mon, 07 Dec 2026 02:58:58 -0800 (PST)
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr9752663a91.34.1796641138183;
        Mon, 07 Dec 2026 02:58:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:57 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:40 +0800
Subject: [PATCH v6 3/5] MAINTAINERS: add entry for Qualcomm Ethernet MAC
 nvmem layout driver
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-3-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=833;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Nfsp9UqMJ6DiQf1+fIzWdTQtxzeqAyqb+1WupyFMJTA=;
 b=pk/kRvOw/Z6jNU9rDGvnanvWORt5XUj04oCKrYyYXxvv52aeIObFFaE/CVrSMkNSnliqCCnik
 bWyqlZsehWED9SvdfKWAN+75xGNxQFhBc6Rek36uFvNPKAnaUDNGP8K
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX9VkI4AulYJtr
 uuTlYEjJomDN98dP6uzbbfZt+adH3WLKfOHJb0CSu0DtR/WSaFg9iYU8Iv7VxARA17mp14QO6LW
 LVYTe3UJl8d4fFN7UmwXsOPeRxBiXrQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXyYqftsH0DQq0
 3mkUFi2Ho14Ee0oP81C3x97wAz3iUF/1iI911EBFNteYHNkNhUZv9iI6maC9BQ4tlw96oKMQHtO
 MlSZplq3PCTNt4+eEtCsdMofUisomhq+Bp4E0QozjrxPeAMpX83XjeBFXJff5GfRfQ7VxQYQKFD
 dZb79ZGsL1u8tNq6TMw7mqBSM3XHGep8+F1KhdhjNiPXql5NioxRuleXSmkksojKDEUTWwMf5P7
 pz0waN/oWdM929paTkPR06x2DxxbeBpBakGPUOD3hSILEwOT/dsKNmX17CXdj+6/62sWzMMkZzT
 Jo7WmzXc/RWgfcTC3YLRSKMC8W+gNrJ/b7WyMkpvFd2Gr404q5wGO8X6z6SPmjdU4RFizaFvHR+
 CAL0sm5BUMy3Pd+jK/BsrBQ5j96cs5bmtklDigS1wicrhhgAoAvuEISK48Dd5lb9n5d1md0OeQQ
 w02XsywYxfE+VBiGmgg==
X-Proofpoint-GUID: heoqatt1e6DxHqzvOTr4bys_bjBX3WWH
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b169173 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: heoqatt1e6DxHqzvOTr4bys_bjBX3WWH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Add a MAINTAINERS entry for the new Qualcomm Ethernet MAC nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..dfc53bb0bf7e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23032,6 +23032,12 @@ L:	netdev@vger.kernel.org
 S:	Maintained
 F:	drivers/net/ethernet/qualcomm/emac/
 
+QUALCOMM ETHERNET MAC NVMEM LAYOUT DRIVER
+M:      Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:      Maintained
+F:      Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml
+F:      drivers/nvmem/layouts/qcom-eth-mac.c
+
 QUALCOMM ETHQOS ETHERNET DRIVER
 M:	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
 L:	netdev@vger.kernel.org

-- 
2.34.1

