Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139242;
	b=jyYyEaEiqvsi2MtOyuOW6njJtst0ZLTlZj6JlhIOVTeNt8nDfJoTOLdcm9eCbHGdsSzG
	 3ILJqc/YtgeqlIDrwkTMIN4/NLj52u5+Xizab0moWB1X4J8zVHdAiqEyFyatPmekXKczx
	 pxZh6+9MAEmRx8+P44saXQfL+ewZHeGLW8yPmxwUy80gy7fGozn/3Wd+I9ZMkgHKMyqRt
	 7jzUverP8C8tWhQrdNNnrDzsYiM55TLctXPP99m6ML4Ddso79e77KqLjityP2FBNTuOKL
	 6n7btXUfGJ+Zqsb3U7ghppfc/69DiHcreHoLsDx3UnNON+JPXFyIE2dgMvQoMFZxf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
	b=R7b2o8Ufhv6fYqmP4MBicxaAORO8s8DgXvvVfhjvrlAegzN1Um57hi5VgAr8pzN0ngYt
	 CphLe05U0vINDFQsp/ZMrsL3bGBg74wEe2jsL5cp7xGhvgU2Q8bQ2q9xr0ixRmTkjtK+X
	 /kyz5gnBUY3GVQpjLH70aWIhnrLMeBdL31cVS0O+e8TqZxRRsoNj68LJoE6fQYM8s3vSK
	 e6YlH6vw/yrniLP9B6YeuXBOOYQ2A7bPHl2SrIseXCnuXJPEZnsHShY3ExqQGRBPzZu89
	 Tf/TgXJZcnOgdeFZWTabc0VDmq8mabi+OQPuNMLeKFJ/C8E3nZPo7ada70MKCxpRVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnCDIuK6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sl3br+WB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76861606A32D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76861606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnCDIuK6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sl3br+WB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6l7X085497
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:34:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=; b=hnCDIuK6/Z87sFvi
	5h0JXZMK56ctpUcKqcUtMwbwMdyL5cask+gzN2bh6lf5UkFgNuZlF8olIPGNwQGW
	2+UA7OjSX0W4LfiUcIvUwRFfiDRcYaveqP4k6FmX8ybUcnLTjRZ7+FtwGdcXun91
	Nm1mLDrzeE38qvKVXytgsh7AnW71QYQIHigSlwZmnXQSYE6eIIsnJHA1pjC5ebbn
	qt0kv9JfqUF1uuY4EmoJQ1pwbIo9s8rh49Y/Fqe6iUajqZHW1PPVl4pjyhfMrmTb
	oFo8qKOq1X484aA/ZJT6Y2LwyZVmpu07lqXA/gkC9mv8uvomEth+8z9KsW3NR3V/
	UPFe5Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw793fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:34:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so11008212eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139240; x=1796744040; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
        b=Sl3br+WBFtLFtY55lC6zqwkTww2IU72ZF+BinxWqG5tC8kzfgYHnLaIH4kxux6Zj+Y
         GNpGc6LHtlsemDGp/8Vn1WbuABz9xsyvA4JRobGk6pkD5yQFxl3KrC7T4DQdw5DwzUNQ
         kl0IxbdtfWD+SLfUhw5hpb9u7CeVn3Iqnsdyh9m5KHtrF5t7kKTfKHcDOeP+tswbvaSk
         V01hERh/Eht7HACuZXETtK67DKMTdjqmBmUE5BELHa0gaIU3gXniWwZlhtsUvxp3myrz
         S6F7dC6pYGrkR4xrlFs9tYPMgKmu4We8osoora30oSgBd30ccaHldC9QxjRbqOnY2KG2
         E0kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139240; x=1796744040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
        b=CvyPQXYBn8MBArUR0sP+EgosjJOWxkSNZVrcJqlTvwKvHH1fIHaJuPwSQmb8/BwImp
         OQWzKFciTwFCU829RHG/MEJ33ANBgamQ+zjNxPvXZIVqg95juMDhXNRnU6BAfHOoU0B+
         ROGa0x1MtXn1IT0OPUoyZAoMwri1KpAyQKbuWGstfR+UhTHmDv3irdl/sBIJOK/gjvI3
         VyouXj40QvVAQYuanw/74KMtzxSbtWSXpvYvdJ1KqUjvsj4PTbX5YZXiWVLSC6kfoH27
         OvGbf0zkHXIcO+HRGvCfhyx+PzwCK/abG4LQPAf05Ja1BYewaNWiGdvRQKC7lr+gSkbA
         Mpgw==
X-Forwarded-Encrypted: i=1; AL+hErH9jU/fg6iYohnmbMZyJfGkCxTfoZChYQrwfvevPHo6oY/box+TkFu6Ymv/5olVpXrE/CuJMJmZI2OW@vger.kernel.org
X-Gm-Message-State: APuU4Z9i1RlhiQnjM9/SM3estOjm+p1vLMwBGlS+rXjnMhqTYzMcu+mV
	v9j6DhD5V0RwFiji1oQBs0z0GDBWc3zekhfrnhKMt+BfSBUSh/UWApBDm+JCCtQ/L6DwHc6DOOz
	j1gp/4Zrq6AuBNtvbluQuTH+Goa4MC/V2cWTe1I/lzjHqlPyJiL+A4FFf5bjr/Pxc
X-Gm-Gg: AZFdTZfWxA+qZ1mQh/liqI+VjjWvZibWIfR5vmC3mRyQrrEH/ZKkH/F6FGJ4yPlogah
	AaJl51oY+lXb78jjho/FSWijcXJrCf/WwVGO9YYl3U2HviCzKSb/nAYD7HrEnCgg1x7PRheFa3V
	jVs4L1Rgr27SosIeWTKumTcVdQwCap2La/4Pz7sKpVPOFzRBXmTZSeW3rjtFerW5MRO2EEZWvtQ
	RG0Y9NiPqhNNNDVfbgbTQTxMQqPWbxcmGnNgFAc12EF4sj6I2u3fD9armrR01DnWWkCW3K84OHK
	HI0R9wRdfqdxsLxuLe8M/UmVBtoa6DG3kBvVFh6CitAG+6FYJOVNFWcAzf5TFplE2lSRl94c6rO
	8LAtmmupQNakXjzhuoAnkDNAig5b3NaX4HiRvSd7390/hC6TxUCKaP+ZHAgtu0GeOA3ycB7R4r0
	Wpb1h/
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr32833011eec.37.1796139240141;
        Tue, 01 Dec 2026 07:34:00 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr32832960eec.37.1796139239048;
        Tue, 01 Dec 2026 07:33:59 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:58 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:48 +0530
Subject: [PATCH v5 18/21] arm64: dts: qcom: milos: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-18-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1149;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=cf1CPEmQqM5FYBqHfXhwmtWZwC7LAXicX/FhEgWg0oM=;
 b=/t8tnnFAk9Kkc6L9ualDfYAtVJRvBTM0hBvlXuKETLSCuFvU3tQ739Zpe5Dz9ju5l4K64IsVB
 MNC2+ZEaDzsCa94flsHwySIvZkMtGQ2GgUOFiziVDrHyeIxsljSo5AJ
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8oUGo4i+Rf4V
 f5xicj2s/FPQXIavffv2+cnIHbfUYIM+XkA6qZ48izxkHW77afs6Uge2mGo+0m2s22tt6Rv6fDb
 8+dU+Enj6/SgwkVgLKp3pzT91UjvJ/FoOo0MT122Ph4GJSwBBoGkNOiK0dyRBc+w0ugYu56asI5
 ezp3siOIRAXFlhxsKAgIhPIHMu8j+74ZPZLSY/+Sx7x6r3DneNwSBchlIKh9UWaRhlON2nyfyDn
 rpEZPqj46n6dN5diAZCp74ROIruZuZjS57Rw4WEC7S6TP+7V/amVUMdxPGjXGEn24u13dBiJDaR
 u8U6tA9XiOYzaKo5+ah7HJYZ+J+xDhw2ZcKMn5Amhi9q6fHjtlUnJ0Ach2IRidx+4MIG/4sT2jp
 mQUphD5mpDsklynivjn5LdvfHLPSmcJBSqq++G9gOTV4Rn1qV094ufDLAJYsGtjGkE7rVjMaRD8
 xN0tDcu9+2mBdGoCkew==
X-Proofpoint-ORIG-GUID: NBmbIMZvZYI06nb-ruSlz2iOTFEPFOn1
X-Proofpoint-GUID: NBmbIMZvZYI06nb-ruSlz2iOTFEPFOn1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8A8ZOwi83grx
 SFP62mqONO+SgT5CoqvDHiwluwBSdQNsade7XDh8ZJphSokyF0/DRJbjwg1vqFyJBg+YIMjTbd9
 qwus4OonPmHFaxQ7vs88p8XGtyAcaGI=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee8e9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=iSr-qRAn3DWi8jR0IaQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/milos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/milos.dtsi b/arch/arm64/boot/dts/qcom/milos.dtsi
index 9cae93b6a610..49ea0a8759f3 100644
--- a/arch/arm64/boot/dts/qcom/milos.dtsi
+++ b/arch/arm64/boot/dts/qcom/milos.dtsi
@@ -1988,6 +1988,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

