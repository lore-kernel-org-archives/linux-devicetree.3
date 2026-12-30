Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612387;
	b=HERcGn9HMqi3RGJjCtaQfbhC5T8i+chlUQZttLx1srfnjvgAeSiQGtd9sl5VibeP6RvA
	 Ix6MdLkIQrXeR/+nWSpMqq1Kwoju11G4yRmM2bgoEazFhp7tqf18TwrYW+kyboBgUyiZ8
	 Dbq8nGkNH/i6RGceX/yH9xe1SPQrBT/YUKi19nBcKfaRPHkovCl22KXNQ2OARBQb1x/nM
	 UQ3Ng+1PD3ZJKjjiUwx4DBT5Cw4QSXi4uh7HitxHSTZnS39CLymmaB2NdQUOAl4O9Itsv
	 9b2cOXbmiwYNbQVhRuAEnxakGrRIWI9dMxvcRQdOE+JhF48RWvKQH0tXWUIMblW7ebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
	b=Uu6YXpcEvwCdU6ks6iOuamyy/sumsDhtJJWeu6S/gxt7jgjjJ/qBwzK+zUWVEDvskJ1M
	 Aao7XauwIbP07n1YeO0FCFKd4KoRZxxMChjhqsgFCynxBNeoHCrzH39WWEQve7Or6nqWm
	 DSrG7KF9cx62JEqDCOtA12n1nLZH89VRvwM02SU++Gduflq+skmvLhigE9HbPnzJTjhTj
	 NzQ4woSITeMbRTwzTRWBth61SGVxLMGKsCApoyEGMimiZtDu53GnNgaWRReV9V9nmq5Do
	 WDcOquNGSqKadhsdETX+dY88m/MPYbuXBqquwloLs3hSL5EVieBhq6c4m2SMV1uHfjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ax1bcDHw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVNXQ3rz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B78606A68A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B78606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ax1bcDHw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVNXQ3rz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU2Z1Nq925510
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kqNSNqWZtBd
	E4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=; b=ax1bcDHwxEA8dDJ5c2P1q0QJ4kG
	8dcX7lsUvo/YnwXsc6XjNFOvAjeTqsiTh8aji3TlmUMEJ2Q5eXtQBYrVQO2CJ6V1
	TTEY14birHazYzabQsUD8BQT2olsD/Iwk6HO8TzeRZW3UikRbdreUuXmTI2js5w+
	RIpJNS2E+vO2PMNMylonaImJoZXaT6ZWgWujj8qBucFCb7q3LhHavK3Euq4Gu8f0
	imiq8KJuxVv4Kv0ZbxFdICfOLJ920Snof9f5yWQTZiqH8K1/fACs3OoyoHf4/5BZ
	Z2iTydRgdjg+3nYeU88G54kQ82oJZAR2QOkk8yWwY8TucovxS2x1T4A2+Aw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40n6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:33:05 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so4000920a12.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798612384; x=1799217184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
        b=FVNXQ3rz9BkH56Kbqr3pSm0gIKvhcTD41DmzJJPJ2YCO1FeB0BiY0GQV+JP5IfyRKE
         LbrpKdTgjZ3+tqBvyfUREwIu44hvyYCWX2vGRgob+fbbanK39Zvl3A9XecUVkjP9TucF
         FxSD36/sWS2HeUfH9tJwOxjBmXq2TnG72cTRUSiDwRfwMIiyB8ifjPpKyjnVxmHIIu+9
         mXohOi5ND3L7ttCiV5U0RzgpaNosR58Q2nAjHWiNussHcuWwYiynZQxWugwEdVt6+Qgk
         GnNPrz3WqrbCwDS4EaPYMz5cwS8OpZlWUmyw7L8jGmZbpNtdshyks1r5HFnc4GBP7Aai
         C4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612384; x=1799217184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
        b=2M8s9s0e/Ey+lOwsevZUrbFNHkM3VzgUCqKHUBCX+wYyFb/8Yn9+aubPxrzjuWbfIt
         pJPtowQupyatbhEKWBPLJtR5v1/P+KW8eubu9djX8g6dYUZ7Gt/hTC92d+JmIESZo61P
         Q+ncimoW+/ZWvkm6KlXcYnWWJrPDQ/5co0Bia6UyJ06ek/SQvUfHoOkP9awzfyNvxgck
         SeI8DRAkas5xQ2WFbG6y3GHwW9h2Wv9qbIDyv/aBXJpiS+3VPu8bpBAZkIUm0G2p1mJ9
         Zyfi52yvmyV+V8LiPtZbD+cSYhD60iNogUu1guj8B/9zUdWGBF+v1wwyD/bgADt78fzC
         xN9w==
X-Forwarded-Encrypted: i=1; AL+hErEMGt0CoSvGfKaph2bPByFksXOVy4r7S7JZxdbbshGnb8+y1Lyy2jlEFUt3aV2OcOCRqxGd4yZTapiN@vger.kernel.org
X-Gm-Message-State: AB4q+uHrk3eRYeA3q4QmNrIKHf0yv7MYa0Hcex6zdAQAw82KKBK/oOfo
	4uWy8vUNJSCW94WIj2PEjJc27qzYTqHTBAQiK60j1qyPkoAcF4/qwMfb4pWP4AeSWnkQVZ8tGxB
	U4irJ73ajnmavG856dF2Pw7JNqyx7YOkdHnkh+ep4/uLAuTt8vMeJ+0PQ69OxyAWK
X-Gm-Gg: AZFdTZe2Zarku5iKbI8Qhl/8VIgFo3EFU4wK1g3cNSBMFd9QDtAj/MCQMywPJGBGRpV
	pvTObM09w7sksKAqZGTUJeYjyQq3iWwmvNuSRv3veKG7VOQtXlOQRDiATfazGuXD3xdNCd/Vw+d
	+TroUH8VPtVjn5qHJhB5xcjOzaFQbRcwYyemYwpABi94LQPOEnDND9wWQXsxK2HSCquMCU598Fe
	ThXIbl+gvfoyyxvuMd5CMl9o4RpS74CgKQ8rkFTrfeEsE9oa0PrN1O5bpZ8Y5AtOpiFSo9Md3P5
	uRK/ZtL8p8L2c0HDPzTIFn0lRmWnp5lQ7Lfvf93d3QEbfKSMMsMMu4SXnEI41haZNwKtpb1HZDh
	EZyvhqX7R9AfmsNc79l/k0de7jkgh6wTYL4ZSqZItHgvGk2xRgDzEuTZbc7JI8bUkpe6ifrGC3R
	v6IGF+I9mZMKcY2cWw0zQ=
X-Received: by 2002:a05:6a21:3986:b0:42e:5291:1286 with SMTP id adf61e73a8af0-430de6efd87mr22853197637.65.1798612384101;
        Tue, 29 Dec 2026 22:33:04 -0800 (PST)
X-Received: by 2002:a05:6a21:3986:b0:42e:5291:1286 with SMTP id adf61e73a8af0-430de6efd87mr22853171637.65.1798612383584;
        Tue, 29 Dec 2026 22:33:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm23037014a12.23.2026.12.29.22.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:33:03 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 1/2] dt-bindings: arm: qcom: Add Nord "AD" SKU boards
Date: Wed, 30 Dec 2026 14:32:45 +0800
Message-ID: <20261230063246.2151156-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
References: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX7hJ14TUzzBS6
 eC7j0XJpkkYYaWtCSNIVyqJ3yjjA646r6z/BA1c/Q4nDi9tDqzbVfSuau4hET+ofTzg69V6WVk6
 MNTHDKxrrXUCB3lgdYUlW6NnpJrvn1F30WbI+7aUDTeaHMtPQDx6+9un85hYLZXt1fHX1Uq/XZD
 qg4qeE/Co9b/FK9w/HLWSRwqGYZSVrjst8ajFIoQvdv96svi8LHfpUK0ugCvyMRhGLfLIixgCiW
 JV/SAFPlF1BjAdVMwLc+6dMVQaLKf1VGR8nvsjK8xuWQS8qQ20EalaiqGeCGVjMVETNfUeBt+ZK
 5d2WP2hiFKUmp6SLspFbqqEB1PNDnthwiJdomgK82POhvqKcG3gGmQnEuW1TeZa4mkLVb70yUGx
 t5GjMg68KZYha3zECd5haB9+Piqaxd/w7Pe0zz7YX2TQJO3xvm7x1plp7fiJ7SmxaNuUI9I686G
 YkR70rKMK7Wnr+YK1ww==
X-Proofpoint-ORIG-GUID: 05WH2-AqYYBAaK9NBn7WYtp5WxYhSr4B
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a5a1 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=vgxs_ViV84PJ_VZJSUoA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX82WOr9m2tWk5
 l+OWovB/HnGAHnyOfiLCPGM2o0TwH4/BYBKkzXxBwoYEqmVSm1MnLP3xchDI4oFusVXaxIWP/fB
 QevF2s8PYPLIs9uiay2odzY/gAgdVVg=
X-Proofpoint-GUID: 05WH2-AqYYBAaK9NBn7WYtp5WxYhSr4B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300025

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off and need a different DT than the full-feature parts. Both RRD and
Ride boards are shipped with AD parts.

Document distinct compatibles for the AD variants of the IQ10 RRD,
SA8797P Ride and SA8797P Ride Embedded boards, so that firmware and
boot loaders that select a DTB by compatible (e.g. systemd-stub) can
tell them apart from the full-feature boards.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..8c5b882a67aa 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -462,8 +462,11 @@ properties:
       - items:
           - enum:
               - qcom,iq10-rrd
+              - qcom,iq10-sku-ad-rrd
               - qcom,sa8797p-ride
               - qcom,sa8797p-ride-embedded
+              - qcom,sa8797p-sku-ad-ride
+              - qcom,sa8797p-sku-ad-ride-embedded
           - const: qcom,nord
 
       - description: Qualcomm Technologies, Inc. Robotics RB1
-- 
2.43.0

