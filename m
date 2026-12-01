Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139154;
	b=gE/8tLKxwnKPHtV7kxhAmX2t23NTCwAWOHwSq1bHFLwAr9rwNZyFYBDOjmCSXm8J0IQj
	 sJ4IjAL4wXzKtBxlCXw7hZQJxItr9kn+yPHEaEUpboflvXxwM8vubq9OJN6AiXQ/Crzqq
	 xROet74wG/yeM0ttCXRHqVbdAjnV5OJZBBHNOEWR2QoNf308bvXoD17IhpkatCLFU++ps
	 VY5/MLyTBOcDo2ZehC4u+TGzjX1Zhi63DjcKOws5C6XsybtRB1G6gILkzEXnw60ft9JQx
	 LOOcovrZmAbyEXVRVoia+Wh39aRlkRf4xSs38MgjHHQw/gG+2WE+RuIV1w1RoQ6Do+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
	b=RZEP+SzHtSyZaaiQnFAAZJRukwqYDy+CzB2q5WRpo73dgD44zuSQ8cnQJejPILdHkjVg
	 IURpsG/bGVP0L3WYCk2Xxxpv6pDJZXSofVap3kw9qS8wguq5xZfD9HoBAQ5SFwJ9t9GGW
	 lOQmufbWfYAqNoSNjTRIa9a9AaLV8SVLm3iR19CDSSDBCA9e5jihOBTivsQVCYDTdR0IK
	 wbM8A1knjqfr3wSn1gE5KPm44JBH1k2s3ro2BJMCFT3vFX8m8nyLKrWF5o9gQmLVkuXza
	 gajLRUuw9B5QJ9RQWaQixhxYgnTS+/vMC0jp7Sfl5km19EwzAW5ZM1E1RdYMHmDdMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTpTEitD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B172C606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B172C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTpTEitD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7utX2102889
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=; b=mKQFD6EePPC5QlTp
	q/+pbTkYUpeJs+Gn5bsybVtehiYVTj+Bxx3c94qrf7o7t0b+MOM5FRP86WAe0k8h
	wykIy3qkFhVTvhJ70eQ/XslZ9Awj14qB7h4jUwoUU/dmNsGU8Olxs95GzezuNOlP
	X0lhiDzbPOUCzw0tixDEBYQE0FKjX/NMfeLmPSTP4Ze5DushjPWVpYRkLOBCiPxH
	gwMYVPipJxTNJXtNttxmtbaYLaWXq6QqJFIusXNQZQf6B1om6Vsp3yeqx51vcLHN
	AdsrqlmvMMfS8RdAlsOgzf+FA+57am0erDaJNCsnjmcQQD0/JWN+aC/CUezgjIG7
	JlMn4A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4thqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12916227eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139152; x=1796743952; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=KTpTEitDREzwrbuAXZeQlFDQEoLU/8XpwRssgANMndB7JT7w41BpqlAlPle8RyDpGH
         zD9Hbuir3DJsj7Gir5fG3ejhlzwg4UwhLOv9Mc6lHUR2RIlLMUnrG3IXOizfggrJNOA4
         UVjSIL329W5QUu1EMJM06qozwJdYzieHxqKJMMHSw41eDL7K3DftIdQTepe+Soq8tzLp
         YCM2HiLH7e4rXKk5+5cwdj/+K645avgyYrutZqw9s6ejdMHE5EgDi8ILHt357lXB6whj
         tml0d1yqXOmNzGIOMBMfoPUGgALnpoBz+9o9KiwhjHCnpvk7H9O0VNSo5lkc/lOYiFM+
         1GlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139152; x=1796743952;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=JC1++rCWJjgzlbACKCwJ9kai83HTrrD+9ax1MkuAW8NenTK24ZWRPknfUGL+PfXLmd
         1NBTVLWyPFKfcsMjo76rgsiPu+3pOKD25nT3j+/kfbSKqBEXviCji+YoWLcsGfDsH/J/
         IZXuwww+DAZFFqMYZ4xZ/Noga5zXcVnEcaMNeQ/j7f8MA64EjuFMh8Cvy5KjKZJchYHn
         pUVF1H+s4f5JrPI1jqF6ASuBnUWpkciqESKKKyRGXIfHo0wGSS0PwIZbq19kkeq2aWXX
         mR0PfOOYf6FxI5AVBHUi68UCTR86pWG+lyC+OV//U1EqS5jrU8asbZ/V7vk8xIabqzdQ
         KsYQ==
X-Forwarded-Encrypted: i=1; AL+hErHqRTGFJ8kzFYBtCcoGPc9CBP+zgSGbpb/KWa5RpwsPU8v9Zw+q6DphToFqXDogbw619M+4+uu5d9I9@vger.kernel.org
X-Gm-Message-State: APuU4Z8mol8lSnYIJCa+jribjlqHEq502z8T2j+4YE4AuWqVbcV6VSmJ
	vST7tDfqh8D8yUMJVAF9niAzXDD2wQa7/eosQy62FYtp7rRW+fmjmS6gIGpnmIW8KVaDjzvgbEP
	ZcQn2yU19lMypipjtZYHU8Gkwnt52TYHsdW7buEG0ifMJ5Ehgq6BQQHT4xGGGI/Ct
X-Gm-Gg: AZFdTZcylvUwmjUs4bQheAxuKmP+aa4/Hz4XPXnj1a3IJASlVq+9UW14ynk4n9nBiyQ
	uxUKVHu9vyCnnoGDAt786jjydI+iPKDZUBp3CoYMK4fJB4UQz+yOXg02MPlW8SVTrxmL8ZinLck
	o5dw6IX4RfXYg3RqPEVX2j2MKyzWLK9rWJL4K4HNlWq6tuEONJDzCA5y5sytNhGgbvwasSHr2s/
	efo43h82yKmTJAKFE4yNMlcPKNuyXmf+PTGDDOxkwFH0a6lVEpYxDOpiooHSFHjfMmmPcJHAa3B
	ZTJYm5QiB/Sc7Vwx9Ff71FNE801JbNjLMvbz0JVQJoZkCUFtqBEWq7DNxi1gYI4Kg+I1SQWy1N0
	AxL2Uz9bdz36V69CTswOmYfpR/EaWNN4c6Jz3a7ykCz+rjSt4mc5Aec4Eqsdg0d5FzlpBWO/ofY
	wvafgZ
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678670eec.11.1796139151593;
        Tue, 01 Dec 2026 07:32:31 -0800 (PST)
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678607eec.11.1796139150561;
        Tue, 01 Dec 2026 07:32:30 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:29 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:35 +0530
Subject: [PATCH v5 05/21] arm64: dts: qcom: monaco: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-5-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1132;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=3LI0tNgS2HRpXGaYqI5/XtulUI7reck8jxOfAKcEdvQ=;
 b=f1URGPe/tAeEPTHFg6VqR3DofIYe/YR7Iql7n9xKYVLAi4odHfDFu7WYEK/K5KSQ4QMK+jxAI
 yeK3gA1rMIXB5Oa5Ro6F1clMdPsaCT+oV1OLAdKpSYJoWj/ssTgELpa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyQp9LzX+dH1M
 F0OPpxuAYcUFxprWYDfFA/M+pJZbqmQSnRjmTWF6EwPZrCllLGsJ7r1rDt82fdVZMf/XM2gHAvu
 NsyP4oWUMP17ZqHxJuwgjgmSDMQNFT0zSxVRhfE2/NfbWw7A848VObKc2oYTG7Ku3tuf+9XGxwI
 7tqJ16wTT0hHJTX4Vg270wp3FZEpDHh6ibrdcOQUL8mYo2BY+UOcsTDBxNIO+G3lQSTeSxOXAgj
 nEUaK2iYQ6CwS++t/cR17k4NRCwVTbhKBSalGH0Z2EL+ImaV4IBXcP9Ws6a7wf4GZ2r14VJAWNa
 CAyshV9u6FdmmlFDt0MniiK1+Nhs2Q+1nkisRMo62Y7U5lGS5Hg4ZB60FsvDqFgC7nLHoJuXy0j
 EOl19yoP6ah0+dT3z4KVA+ul1hhV5vsRSdHrurfjXm17ktKezbwwRVnCZcBZmSkTbMx5Bh1rCCK
 qFCgYoTojY2+Hv/LnVg==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee890 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EzTgQT2ADBj4VUy-sZYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+JGa9e+Q5hYr
 rCFkvQByv/fj8uodgSXwAmghHRB6oUxrg3it8cMuTop0zxYCMHJosi24CFDbYhbXA5ECyR7btAb
 OzUkuSsr7aCKWanAOUaxieJNqMZdkbg=
X-Proofpoint-GUID: d325hIEFOQWjR9_07bFM7BZb86V3N43K
X-Proofpoint-ORIG-GUID: d325hIEFOQWjR9_07bFM7BZb86V3N43K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 3541313a79bf..13214aa77279 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -5113,6 +5113,8 @@ adreno_smmu: iommu@3da0000 {
 				      "gpu_cc_hub_aon_clk";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		pmu@9091000 {

-- 
2.34.1

