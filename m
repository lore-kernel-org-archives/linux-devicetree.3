Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139140;
	b=WZ72keIX5eBfxQVcVnpoR2IewNeUkbw3EBY3h0alubkxKlOg693nugAAnGwku19kXBBw
	 8lmBTa/5bM9DSZU/5rv5XKz8lCMLZegqjZLtr8ZTXHxe4wgNQQ+H/FdlSU91W2oJTofp4
	 cUmU/ThA91b7tB3Pnv5spZaF1Hb9OO+UYzngwhk63c+OHqATRLMG4JdNlOlbNiLNBEmff
	 e8MwK8vOO1vVUt82Y9+H9NZH2opSLv79pLC1PVqs2E/Ovev+PJtbiqazpdmbFDUIHRORf
	 ZfH2o3ufbN6DmsjEL/fUPAMAHBK9VZ35/qfuGam6d3YSsNBqm+idAZPgZGdatEOfjIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
	b=uv8iIkRcHE7cf+A10FDGnYd55DdzGpSB4S+pupvbfwasEg6pCTf0ukYahA7fgv6cspiD
	 VG0NEC/Wzzesn+eRO82AZCdy/xmE910eCPV4YFyuPMwCDpM9x9CiYY0kl74qQz8VrVgQ8
	 z/ccqvf4sXJD8dcGxBL5T9cODFgR4jO6SZYAKNgR7Q3ktM+KEPdwPlz+VrL1jxd9feSrK
	 77umwu5DyzrM95prSAxw8lZ3IVfRBC2gWjlfdG9H73FDSroRKa6Yn/Sb+RnAJWOArcIe5
	 ngRU3wH2b7n+2o6VNQvieaUmjV5j0pOxDilI8GKYhzfQa85r8nrN27bgZEasWh5zi3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWDNoZT4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09471606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09471606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWDNoZT4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7DpL1719460
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=; b=ckRaHDu8Sd8fjWQU
	7VCpv6Fy4xmjRTuRuYWi3NvQNaH2m0ZukHjff5pwr2l/pHoE/HWEjJXE9q7GtCSf
	L63bAgzv/u5HKgPfnLmXu+ad9cy9b7NSwJ3H0UFVxEXAB+WXoixJ55+KrPVFeS+0
	q6TcIdA7ANBJNt1+Q3U553CgN2wewWuQTnTajaYDZZW5OQnF2NpQxkKKMniLj5oJ
	yq3CKmDYapY8+AfyrZB+ShwRv7TAg1hBMtyOreQP2/nk0Y7jhGZiwMJyIEZI2sqz
	1djHEW/vKkIwf0Xu2h0cRpBmpB5OWREp35aOsZ0eJtTZtahBP/pczbREownQ8FdZ
	1yQDAg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9nd5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so7694683eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139137; x=1796743937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=MWDNoZT4nJpZMm/6ij1sHG+7Zk12uYxMD1xnqM4Td/Uc+C4g3bPkkuAhS3XtxHfhu8
         fhXUaxgmfRsuF9Y6LQyel9XJGVjED0sYIb0bZuYuNjdk8rf+Qv7S75gMkmSM4dyPgtNJ
         vke1dT9617IOw3ihw0R0T+eol4a9ZL5YRmQvU3jodbeSfrcEaBVBoV/cePr1gSgxOucV
         Sa7nuqJjX5FHL165nrvRBc3gyHvN7u2aYqUBCeEPL2aVDpVdqQJhsYo/NhiZ8H24BGg+
         hu7rfrWALN+jjefojmqEzO7lMRpKBM0ZF5CYlHZGALQt23DA3MljuVixSpOKT7Oyjuq8
         UGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139137; x=1796743937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=AF4hJwxTg1yNsvEXlBmZfG3KcAS1785kvpti/VYllw+QEc8R5yMB5PbAwQi7+lxfDW
         CYycm5jBOAmoGujG4bj6gwp9j5LshAD1bNxO5bnBZhdFbXwMhabnjiT3QJX8WOsYplds
         9lMHbY/DKwA5VDokkaZb4jn1G2THoTb8M1YKNaKTqgfmva+JHuj2atM2Neg1CUCcFddI
         wvbDrfAFZenHvDQPTrWylT2YgVZQSTQ98Oai2jZKM1CBsGSrexkb4z8JAyVAoOsa0ujQ
         QeyL8Vbl8WYH24TYlZKy2IR5utH3a6z3fdEtXyimrclg6ERIM/lG5kR+LGX0s/B8SPpI
         4x2g==
X-Forwarded-Encrypted: i=1; AL+hErHPAsP/ayC9uBWlSoo7+LWyCwqBr7QSqO1ZlW9FOMXeY9S+4YPtiq/ryP4Hqg00GR/rRbIprSn5laEZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9XfGe/8YvGe0DsIYGvew4vUwqu0Ngg2iuHuTo88u9QTbQuLzl1
	7YCHhWgyGTAL2HCGGUoY1ALRpViTjH4rjI0up5vs1n3KPD5Tr0wJ4m+9zIDArqjR9xY4kwcEm0B
	dbSdYIsk4cDeteSjLiQmq50/ueX0aett4tPaF5Tu/htQ+YuaqLcMNttoTG7eD4DEq
X-Gm-Gg: AZFdTZc8IMxtvq5y0raEVdNVwXe0rCBbCOUkIdn1j4TA4ZQA9St66E8P3J0PGI7DWTi
	/tPdnMxT1JX7EEWuZiFlZ+bXGMTSga26us+/XmncIe4xM//VDs+i6qWxZ37odlrc5DL51UO8xPV
	ymVnXq3rnT3yM4HsGbsYHduwNL10c5Kpgeeo0kffbQevxeV0flTYzFXFPJ17N9CEiMqk8QZ94nZ
	yFXZmKDcSmwBigSPadnOkCKexrXMAEKkJ68cQXZ7n/t5z98Byb6uLnlpuyoRY5dKJSIak2i6e/1
	aqJInYVubQ/qsoZWtkS9f1Y0x8B59whx9yNVIxRj0V0/1ELQM/axJ0q095lX6A9itDx2rksh2YC
	8udPBTD/trrac7dC88HrskmNwfrrFoFehgZrxlEksyfPjH5vOWVcIERc00rZyBpZOUSuYhwT1nC
	2XC6/o
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353925eec.7.1796139137236;
        Tue, 01 Dec 2026 07:32:17 -0800 (PST)
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353882eec.7.1796139136484;
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:33 +0530
Subject: [PATCH v5 03/21] arm64: dts: qcom: kodiak: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-3-4d22c4b85e30@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1179;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=FKUHukCpObT0gY+pOR42ZSULE/0KsOTRS/Z8Ul+SS7Y=;
 b=GqAdpTDUxVc+fLTYBPhXfOju2xcVyhvRbp5gzLU5eHB4zJaISAX5LQylp7FYN+umeaVb3YAhh
 h//hGziI+WBAAgrUOWWJRAX8C37RHdDrydvXjNpCmiwK1mSFi5Kzj2i
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 2W5dbG2y0TQGVN3XLvkQ4qsW2nJOj-7I
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ee882 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=wmxX9RSyIuGEu2EnybwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwyDCYTItCaz1
 Zut0Xs2R7HO+v7DXZKtD/iVWfSn3hHPbpOfcVGZj5F6zIGkvcrDyrNbCvrpnYilp8ll/+C/b/hB
 Xj/9NYc9S1OF8S9XcQbIksSXrb9XOdsklYVg4RzAYyqjIbnMxk0NEpH6ZqIqwYbTyPrYQA5BqTY
 0xmYzrAIDlW7G1SoLwuQZP7WSl9k1eqARsYuEpH1fcaxzVarre1gi77aJe6i6QFL/u6xSRMgwt/
 dWJ2mbKZZ8pRZixnT4zaiNPT3R4Z2WgSsoeeTZpEVoy092YzhpcdfDPtJGQaq/vvO8Mr39TVS76
 9TABF0O47yA7iHdNYuNQBAslOYasCYS9/UHHQdJMoeXrXE89cJmHcR5O9efDARbRuDJ6bQPTNUd
 +XCwEgWWgN/vqd4QpX08vwkrFV91hMFboockhWICKwb4PiV28w8yPeyW2062r64XQCinZcaYUgX
 y6bko2a85TMFiHJXiyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX11MK/7KKWj3E
 zlr9tVcCavWi5mnKLaiHa39w6gYymSBUVuMhkAuTcLpqJUuo0B4oNrYd9cEWsXrapy5w0Clsfku
 o50ozjJOIcUKLuZNlWS9SRkOBOTHSG4=
X-Proofpoint-GUID: 2W5dbG2y0TQGVN3XLvkQ4qsW2nJOj-7I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..c142c7cb509f 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -3413,6 +3413,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gfx_0_tbu: tbu@3dd9000 {

-- 
2.34.1

