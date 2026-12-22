Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952710;
	b=jw9T4qK2i7Y0b08WA8sI/d8vT+4jTgKr9/L6o8Og1jXzpjmekv52T+DJ26o0G3jo0XK5
	 33BA/AQo5elkPL9/Z70Ekq/+LChTjqIkfRIsXf2FebBkV1B2bQeQkF7/XXctn6gNS5cSI
	 qz719191LwD1L3ih/nGbuYmBPHAiDchNtUPE0R9VcQqj3J8H/hCdGp7aIU7RC3J90Apcu
	 YZgxAB3LGDuzH8TAzjQc6fzodzV2utNHn2SvD27ftS87Neo1eahcBkldV8HLvX6R0eQwx
	 fdQ14KCoh0ZQKCYddlQVRMBlugGdvoEH+M8snUWxfIOVEHgqzSi0CDGV0ptG+FhRbgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
	b=Sf7l6MrH+rik5teHeBD456svIQDUrxLKG0K+yjyRduvCTEEMBTp0A2ZSUH4t1YG7J+hW
	 gTMh3IOjQslaLcxB8tkJsF9R9iD/8OUeYTIQDQuUpWHkFvAObFx14Lj6qO57B0j7NdxVh
	 99LDxynaJeSYeChMCbvXDL9ME2k3OQjKM5ul9gnwMO6Z8SygCiBY1KYvX4VeKAQj6lZvC
	 HpxYHh44lmT1BpDTDFB8eumarM5wAkg0pvo/Fohr0gq2nOYV+m39LMY6yYSBGHgY8B6cy
	 yCuEmowZ+gqD/nnl06W3YGL4emv7EbP5uQwidKhbWdjJmWWqYssq4WpKVI5WH3yQG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJCn5FIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MLF7KP7/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48FD606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJCn5FIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLF7KP7/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELYw23716708
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=; b=pJCn5FInyXPk04Hw
	h8ACfgzmzEh/VgDJjxstzQ5dF11MklgxxJWRf9QbIgE4drhpZunFBxTHYfcY8rAp
	mOh8V8U07n8E16A7DTs5bB6KRoCcEG2aEPTTXgKeFiD8++he7a9Bb3pNGHayUhNN
	PyZ6+dcViM5Vpo3oDSKvqRUVjHVtDZIiNjTboXspO8fY/cZTINF3hJCAY7X1l0TB
	i1iih/Qp6FER/WsyOkpRH+OpMKFYwuP76luNfyNULzpU4RLuTUGKhXYbDZFPWNzb
	llYYN2NZbZPwAE249x2VuLDSUbRW+qdCfQx/B27P7Nd7oFC+OfbTYMX85iTgCjtw
	Y8Jt6Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29a6cj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a358a57575so36798241.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952708; x=1798557508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
        b=MLF7KP7/Nn0v/6hi8u6fT7VGg8KDHhS5wjzTxrziEoQPbZT6r00WhzOwco4H8F2Lg9
         jEzEa2e+SlC2hB35lNPA4vMavjqSPx9gIbyJS5bq3Vlk969RpDsUzX56uhpxNpij5O9g
         jRkHL8rkT6CdSHgtmJXW88LIHXFNtyEngGXLFaULhdTQNJHzQkvKHjo2frrvKHMiHDmd
         AJszAfhsq+f3ttUV0h74Lu2vqUDHh5M/t3AyH7UbMITNao4txib52gjzwpld7S434RiQ
         QvP5to0Rl/bjtz2IYnuZWoiWhzHe1KfV7qrgYipkutN4+zIRt/mteOb4+f/CjaEO68lw
         6J2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952708; x=1798557508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
        b=hDmU7UkTnkYi/hOPW/BHMGNZK++Y4VRfOuUnAKITHsfjXs74b9egz5Fi7NYJ+WJoSv
         KfpNLxVe/lfbAbQNLr4mz9EcfRi+RsFS6rYhZhXq7q+PU0E4qS5SZ0qLBBmQO09hH+6y
         FSmwLCCVaZhTDXTB/gtA8ysMDZWyqCUs3DoKIyiu67ZnjebAMeR41WIR8YpeRNV2UoFA
         7AJJdGzF8/iB2N9e1nbTGNIL+GBk1Q8J/qPH+1TNl79ik9Hzob1Eof0LLiPElH6/ApzA
         2NVi49CSMnejHvSCWtQ2Ece9dOq840YFheri2gQFBZNbr9Max9Iz7dB1IFS7rS6Y0o+4
         LW4A==
X-Forwarded-Encrypted: i=1; AL+hErFsAux7dDakKa4MMcpqvwuiSGlC8PZo/jBP1XlqhrPLQuyk91oBUwbZ1+ngDQnXsS4T/JeVPXQiTZ6R@vger.kernel.org
X-Gm-Message-State: AB4q+uF6ixGvYjenmjgj4fVn4mypXHtT/4OQVPBlIsieUhnNC2FQu2Zn
	TUyt++r/tfbqLDlAA9a9sKWBbny1sdIUpO95zuO61PebSlYOdbojEpOLNhYdASc28e0bhOFa/FV
	fNEQ0EHkvWfZ4+/USR6aOHvsBm7KDpSUe8YJzEfoPutN1TpPPPsuIv8PwcHhb3rXz
X-Gm-Gg: AZFdTZc+9r038tXNYLU4mkYEgWTDTpOOjADLBlqr/AG2yPmCTxjquSzNiil4LYAeWYN
	1ssusA77dq5T3bhpXakG/U+uIsApfN0LMqy2Zt5VNvrjQJnV7glfx3PoiagcboIE0zJlURjT/hU
	V21LHOCzr9FDLlM3HaHhYySyT4oo7HNB2hijWKkMLBOgW8Fj829ec/2u74kZegC3A7PSg5BNqgm
	xcgKEBfm5kX9gbZyOqTM0uCAzr4A14WE6ben/T1mM1EZFBJWngSgQT79zY+ZBsOvdhLT8dqG6Ij
	RLnnjeMSfZ1hrap1w1IsnAacMAUKvxcPtMRWopo+MtU6O1CwbAYuc3LbIJkZAtgDnjXAH9e4d64
	gLc9Uwg/c2KcGaC23BlLdLjiae6rNxmzSslNqijx1g4XnRk56Ouodjh5jtCX7eVWXxjHD9uMN9X
	2Rp8tqmA==
X-Received: by 2002:a05:6122:330e:b0:5f1:d787:ca40 with SMTP id 71dfb90a1353d-5f1f4bc4e0fmr852576e0c.19.1797952708295;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
X-Received: by 2002:a05:6122:330e:b0:5f1:d787:ca40 with SMTP id 71dfb90a1353d-5f1f4bc4e0fmr852567e0c.19.1797952707834;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm260618166b.10.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:16 +0100
Subject: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu: Remove
 define with number of clocks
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2375;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=3U2+09sJzSCOK38ptJnSULSExNvqXZbYb/Ha1zauY5s=;
 b=kA0DAAoBwTdm5oaLg9cByyZiAGsqlL7I5BeFJdm4Ffq07y87Eezj21+iQg+A6nF6NgFASRYk7
 IkCMwQAAQoAHRYhBN3SYig9ERsjO264qME3ZuaGi4PXBQJrKpS+AAoJEME3ZuaGi4PXOEYP/3/T
 MfwoaH3RBvuQ+y/jAQIZqRlrQxI/8oAbW7t1sB5wW00IQvnT1AORg3xQ9DDyIrd7OkxE3DOVC7B
 J0D4TzAmjSrTQ8YbtsQo+q+GyC7fsxoS1N6E8v++EqtG5qfK1xHlz/09b1nTLHvwyTz4qaWUDXD
 W/4ulExvoIPiecQhMOx9mWdldVQROt1/3xM2UYDLAmEGFWZC4VwG5Ba2K9XVT2Sh3C2xPJqTh+f
 7iCjGZoDbw5IMucUopsjBI53YPKrzlww2pN50TWOc34xJQWhhsUM2N3RC0dyZm4MUW2uPfBAUh5
 cgw2F14WW9/vX/wN3rbfLKkw44VcNS4HtVcVMKAXhrcL1toE7MNL29qU5laWq6iueHAjMMtAwV3
 7soJIAMfXq4sbFc3u0PTLlcT+I+j9ec7b2lQIigmRY+SXX7Z3leBkXfnuZ/YU7QjqPuW3DQgVqY
 CJQmB/Kqr0x0mYWR7P19LdqZ2Q0e4UM0HZaeViRZcO0/alEBMk+R9LkemJhVNjwVKlz35U+PYpK
 1r+/5WVveCs1ndyJFHpWwNQMFI0puUh2qPV12iMaSowjAYCW7DdYqoAi156eLfg4082GQtnieC5
 mYxtA3zol9p6wXKgAIYDgcDytBYQtdvCtmHPo1nAO+CvCbh19IADMQAzfeAPN+3AgeW+g5JgQmF
 tbxdL
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX8nAuvgJhNnXz
 kCgK/AxCRIbbikJJQsXN3PY0QBVtGK4OlCoIALuO1OY2BS0ke0E+nPmPm8YsVgplz/Eic/rRdoU
 mlZL8XNLljNmVblxeWNQLJCNUCEizig=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXxVRZMP+aoplm
 pj0mw9QXsl0b27mYGl0QzfixakyXV+s1drzcGJQ+3UORmdzNC4NkNKPWRMwk2Q5Xcwh0LV1V6o7
 vOpCasAaq9iNv0u+dwDjYtSMmOgA3iOPaB5+kK2IW3LsDN8WYnhxJGrhV+q8alMSuI3BETdafTM
 NVFxd3QpAIj3GRXwpmwz5AzNKkgbaTkZSHXkX92bUzjYLz3xscX/IegXZzh+9vijEro5Z5jy9ex
 uryE5Bya01bVH1AmwLKiiCnsSanoCcAtuVwkBWEELUZCEBNYXjVRuIua+z3g3LINAI9HZ5rq9XZ
 RveMeks9tZSIYM8C9a5MP72xROHCly5+fbSr9RCDmVcOj8OBbZa2xOkpd6yKVuF0qPijkUQAU8h
 zRK/g4GPL2c4z08tyVuPQIgeQXFX+yoO6FKBryv0Ep84epQeqAE9qJH1+f0h4jwajbhLlpLHQQn
 0iI0GSUXvW8kJ2pjDBg==
X-Proofpoint-ORIG-GUID: jjbadqpfdIak5imUJnRd36C_NQD9Ef2B
X-Proofpoint-GUID: jjbadqpfdIak5imUJnRd36C_NQD9Ef2B
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a94c4 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=40ZadQG_5TSpUFOob3gA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.
Remove it entirely from the bindings, once Linux drivers stopped using
them.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/samsung,exynos7870-cmu.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/samsung,exynos7870-cmu.h b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
index 57d04bbe342d..950db40aae5f 100644
--- a/include/dt-bindings/clock/samsung,exynos7870-cmu.h
+++ b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
@@ -138,7 +138,6 @@
 #define CLK_MOUT_MIF_CMU_PERI_UART0			126
 #define CLK_MOUT_MIF_CMU_PERI_UART1			127
 #define CLK_MOUT_MIF_CMU_PERI_UART2			128
-#define MIF_NR_CLK					129
 
 /* CMU_DISPAUD */
 #define CLK_DOUT_DISPAUD_APB					1
@@ -183,7 +182,6 @@
 #define CLK_MOUT_DISPAUD_DECON_VCLK				40
 #define CLK_MOUT_DISPAUD_DECON_VCLK_USER			41
 #define CLK_MOUT_DISPAUD_MI2S					42
-#define DISPAUD_NR_CLK						43
 
 /* CMU_FSYS */
 #define CLK_FOUT_FSYS_USB_PLL				1
@@ -203,7 +201,6 @@
 #define CLK_GOUT_FSYS_USB20DRD_ACLK_HSDRD		15
 #define CLK_GOUT_FSYS_USB20DRD_HCLK_USB20_CTRL		16
 #define CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK		17
-#define FSYS_NR_CLK					18
 
 /* CMU_G3D */
 #define CLK_DOUT_G3D_APB		1
@@ -223,7 +220,6 @@
 #define CLK_GOUT_G3D_SYSREG_PCLK	15
 #define CLK_MOUT_G3D			16
 #define CLK_MOUT_G3D_SWITCH_USER	17
-#define G3D_NR_CLK			18
 
 /* CMU_ISP */
 #define CLK_DOUT_ISP_APB				1
@@ -254,7 +250,6 @@
 #define CLK_MOUT_ISP_USER				26
 #define CLK_MOUT_ISP_VRA				27
 #define CLK_MOUT_ISP_VRA_USER				28
-#define ISP_NR_CLK					29
 
 /* CMU_MFCMSCL */
 #define CLK_DOUT_MFCMSCL_APB		1
@@ -269,7 +264,6 @@
 #define CLK_GOUT_MFCMSCL_MUX_MSCL_USER	10
 #define CLK_MOUT_MFCMSCL_MFC_USER	11
 #define CLK_MOUT_MFCMSCL_MSCL_USER	12
-#define MFCMSCL_NR_CLK			13
 
 /* CMU_PERI */
 #define CLK_GOUT_PERI_BUSP1_PERIC0_HCLK		1
@@ -319,6 +313,5 @@
 #define CLK_GOUT_PERI_UART2_PCLK		45
 #define CLK_GOUT_PERI_WDT_CPUCL0_PCLK		46
 #define CLK_GOUT_PERI_WDT_CPUCL1_PCLK		47
-#define PERI_NR_CLK				48
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7870_H */

-- 
2.53.0

