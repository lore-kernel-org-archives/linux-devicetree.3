Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016344;
	b=REFepz3+fTFvVRgSRV2oozcroon1XAfyilqsBV4g86L4CZVeXYXsc70L1BaEJCvb/Sdp
	 3mOs7yNCvo0OOBnD2QdU24feS4QLX7iJG1qJi7RkQysDWvAO55USgKj9iukYiZeKo5pfB
	 2ZefkMhB49sKqzDxua8DxVNTrDBcUzzmOl+BkX/W4ZTSSa4Z9lmgNDaKr7eEm0nvJr1BH
	 eFgDcXHr+0jIfyW7+XYvkx6Pb8IN5rKOPBfVvI/kS91XuJraGB4gthfGz+taOpjAWIe9K
	 LkFZhGwbSuoQum8v532r/IG0orR7MbrdZvV37pFeLP2uUnQES1F7I9kFUtxxwxG3mIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
	b=BXE1lD5oM1hTbNchRLv7dr2GTq6phRE95Zjd2G1Auo9uUCcOtSHRx07cv3heldrJhRzh
	 KVR4mnaY22z7jToT31lSvoWcNdr1xK0PgmDvTiOKKYDB1CUjlaSidRnWt79BzwFji39sG
	 E5m0EePSNyoEuuinDEE8uLGZGmU/QwHcEkE7aKtkQwZTv0xgw+C6IsXS1tFWT2x/Dn1M8
	 ExLNAQaYH7753+FFCSnP2IoiHd7XGJW7w23tJn4s7TgQa+oK+IyR2bgR/QpG/kzstWX2i
	 R269NKBoe0HL7i8CjEqQFrtwe6FYSCWgxfviTIyVzH+ohgALjIikOS0TscE7GDHC3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21979606A33B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21979606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p7jh2100260
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=; b=oUPLxHbA4mJHip7G
	dYgghycP73IeewqB/A9POPxMb+cwkuWWUtrzaM0MqN9j3iWzPURdTNtn3Rgz6I32
	nM2QyWDnRszOXuN94n9hmQZuBvayuvY7xQS2EFgSOoWtHfwU/XCBjI4kLNtsq+93
	K6LLgVopCkssrQp0pEbegY0jwcYRJEcUUY8gn4bzkoW7/uH71ZffNVuojwWblA1D
	bQ5zBHU4IqzINIC3H0ARTQjxIDVebs5dAmgySpLzh2MGSMkBuUSZGOxGYN0iQQXc
	8bkGVHPk2Q332z9aSe36Dp53E0C9P2dFLPhL4IyE77aFPF0k5wSCB/e6fY9PQMm2
	ttkBMA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacavy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso16129315ad.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016342; x=1798621142; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=Guze+0x6geytTlSO2gIdCNDzFU7Dgp5pcLftRv/EFgk4aA9BameR8D1PsBo2kGXEVy
         QQlb2KPJVKxdhPziWmdHhP7hDpefdNvwhatJzbIjJawIWZ8WyiXy71zCj1ogeCskD91F
         uRMGGxKwQeU2Jx49/+1nl37mHY22ge+LvnAfyt+QVaadb1V3lsP6Oy5YYZ35jjil6j2s
         iWzciq/1PhNcJd3Hkh5kCvr0f6On5FGspI4XPvH+UDZAqvtYQQMFknQa1Wkq2XJn9siB
         ZdNaAiS3wBq7mQANQLI2hfdvKmdrWwqP67HnvOuReaXpOxKJkDGj6706URluCD22dMXF
         oMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016342; x=1798621142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=rKMGw13DhbbaedeBcSMA60diHagL7XD2iexQIAbxMQdGz243OCclAtdTH0TJy832f6
         AXd73BkXwZdm9Tld31Ji/X2dxDi22caVQ7tT3hACSU04uTEI/xMEkMPA6ZrJa1LX5dQx
         OrmeJ99OURTWP1Up12aeSvhpj028h8/Z74pvwA3ZdLWKJmCbboKewWvPQ8L8H1HKJFIB
         ecFii+maxkK6VUESst4ni0R1U1YEF3Zxs9PqGgFd0ObQ0oiaLcQ6zjjGOquIVDxmbswV
         CAK4ESMNF3pWPDWLAHxL7/jc3rkioLdGcs++IVBCd40TtKI1ujzBYtgc9xN3mpekY9b1
         7ghA==
X-Forwarded-Encrypted: i=1; AL+hErFWd/CP6R8tVFxKtOWLtiudMdkZiiki7hmUrPM9YIwDsQFWXlx7TAL9N95QQXMieEtgSOnUtiYkTrsy@vger.kernel.org
X-Gm-Message-State: AB4q+uF/N64Lqh3Krz3Wv70b/8Ze99ezbXuRoKmHvEmS8vdvWrfJdLTQ
	tBMRUY/DnwhQ+2/3WfIMsvy2+nOMbCTvwCW5/MoW6XualPQD41TX3z9fcRzxJrC65puBNKspV9q
	WB7BkJ8OC/5MIWWyaOqMO9vhEhm51VxjNKTJFpcJqqkJhQI2EmrK+vzQZ+IhtbkP0
X-Gm-Gg: AZFdTZcnQDbRKP8bf8JL5U9i5u9UlnjdllVjUyseP9Btoa6+4D7OSAdF7epMjOVAakJ
	oPeoDgXFSX6yfMtbgodflSWQCyjiUO2DA8XpPqT5xzxfW3utNtXn+DWwmaXJRpxXxTv3nqIyxCJ
	/BCIX5SQMszaftMhuGVqh/Qmg9+BIBu4Ee/vJDs24OncF8aP2df7gRfwfbhHddJc6A26yYkQVbU
	aI+hkfoGoYgjYrpX47U30CyFS6D57kyUM8aDS8xkdQVSkdNc9HHX7t88Xqh6KEuw0J0Gt1iMDsR
	kuTvxWCWNAxLiBSbVwbULLznruX4U9KUHrh49Pnwlvk5f3MCBjGE/RhO0VpNqpmOyFpPv5XV25T
	A+q3AMsHqlOumaLi857T6oRLAwVlRYP0hsBuaQ7tdB0Rhdqcw1M3T8J4BZ5PqodaLu8kT/R+ZRJ
	XppLrXgRfZEyPr1KZN0w6b+Xr6umn0g6lU6m/udMtOB2yCVWXcUA==
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858415ad.0.1798016341807;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858145ad.0.1798016341337;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:05 +0800
Subject: [PATCH 4/9] arm64: dts: qcom: lemans: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-4-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1210;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=ACmUHen0uKvfoAqX7EBA2w2Jr1ruqR9M2nTB4xV+/A4=;
 b=L7Dtfv5bNuwwGvNV6LIfDnY0tjrHGB785/MMvkx1PHJGD7oS7GO6+aw0TJ3uy1f27tyPB+Amq
 8hKyoypJW5KCwhxOR61nzCp8zSZVdgtfLMIBB4OOq07IJ24yQiqeqfO
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: ob0wnVoZKBCvDRp3O1BExeQe2b-DWmfU
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b8d56 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CwaOhjkCwhcN7lXlxcYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXwIO9VGgecV1b
 eU/aXlv5oSPTR3zscRUVgVyWrWaxiOQLEZEgS+JZw4/l8wPLh4S8K8SZQngjiDlv8CSKTuZpqOY
 Zd2M5yRFzWlPiW06tGuxKbMR7wBVSpI3lESuiOsnZYxu5G+WqXH3gg+3R1EK8baxyv8U4J40yzg
 moF6ed9N3BvxrgOzsRlOiwGle6bQdvy9hQeM2wMkapAlJsEpxssHA+yuCPt0Xmyzc7g+1OnoPnb
 EIx1FGK63iU3qjV9q8hajHTzDMMLqjKAfmWoHY+aLgVqgdBb+CkOoaYGI7ph+3w1QIrdxc6c+Kt
 xiu3GfNNTwb0GzQK/BWy296O3PBJCoBL2FBGICbtRi6XDGvk4akWaqrq0hJ49BdwbjX8kEeGPx9
 Z/HGwV2tAbCgnAkk/T+ZUDtxM+uD/xlDIEHuFcyuo8452BpTUiT/tnJ/3d9IUnsD3QWiYJSv1CT
 SQM+RYba+NPtwRYGwFg==
X-Proofpoint-ORIG-GUID: ob0wnVoZKBCvDRp3O1BExeQe2b-DWmfU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX54BhnS0L20kx
 Lsmbe2JHM0LYTdT8aNxbNQoyW+X2spf8TVyFdgrUZ2YZxcs4iQhulxYqTLva4W+rFIOfW3a30OZ
 3jur/oYRBYSTzzimFfMaMoSs68mWqfQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Lemans firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..897319d54733 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3824,6 +3824,13 @@ sram: sram@146d8000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,lemans-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};

-- 
2.43.0

