Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360313;
	b=0HKiieLD7nCPFUBRdIg7CT+ohqywU3v4pLQPDvxiV2N0opNmsEhjDIiRtuj6AbYTSHn4
	 6nQsCilrWmx2BZrHshXyPv6gXIAM1wNupbeE4WZgZLjoNnTlWr665jsFE0Y9W8Y9E/SNT
	 Lb12nPCzoM+j0ufag6YSbKIBOvPJNgEs0uR76uhXBn3zZKnQ7WPFWJgGdLF7N/3J4oOUB
	 nwZ/bN3eT7+b2AUNo3oIhfh7GuVvufsZb7EAMvpNJBoSWTn+2P7IOoX9Leu9Vbl9BzONr
	 dkD5vFA6RiKzNOVk5tySguWKrH0erUa64sxHYyVmb38ozGREug4l+JkRLVk6KmsudUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
	b=yzqs3GJXgZSwxrf7LyvHNKq/NDnPpOLGd9aiWESqaduuol6buspvQ4fiNp4UQeEn9Sts
	 AA97e9d3X+dPUSOMOjUzU/O2s3SF39UCATQFS8H6/ODNz7IEP0pVmIydkg5UR1E3/9QLl
	 EgeqVCMVNHJcxkXzbkXn34+q59okaXRE4HuW2Kn+8VEBHvTjsT27NevaG7puXaIyIZt6m
	 wEetslYjsGjJrtlyDie10y6h86L4+nyDRyltln8hPVTMXfR3XGHTetGaRvjkfpZ4vRkdY
	 si+ulKVAGthpQbI7F+HbqBEKSS8BpStfYSjKhZXuQv6GFf5PbYllds4HfjWUn/y9tPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U6g/On/E";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ty+8f1Cw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135B4606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U6g/On/E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ty+8f1Cw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7weRJ724511
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=; b=U6g/On/Erd96GsPp
	EDA7gZfZafNIRafLIOwUKXUSKfNDR2hwXYqSJ1+1+2AXMpqMLQnMHYDBS9JM1vlo
	+4l59woRoj25SR6cNiDYyqxQvIjgnFdOm6+dI6hG1OeIV7JprwtVwdgfkSxYGBHt
	b5Pcgn2tW6Jp4tSCokmAc4wuRawRoleqSP/2WZoC6tDfEVFAu7OS3QSwC7TEEsOW
	FpjuqJp6aXfoLERpscDhC/sVFV3c+38ZJ17ZwIyRQ3fbHHC8oP+eHEnD70JZAjxe
	vp4jUgRAYPJ9GuyzRdzUxoNiKuRsY9YrbRuqcLSAJ93CKNMSzWYwoO/FKIUAneK2
	b6/L4A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh27vp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9534bc86563so486079985a.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360311; x=1798965111; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=Ty+8f1Cwu8jsHeL68WiC/ig4KzN7WCe3IKAOmwxMx7s2A1pJ9wEDr+A3Ixz49F4TG8
         /PpKtOr7kGhqIdwWe586Qg9czeON5PT8PovTZekZN5E+xGBVwJuhvLzH7j1dghrjZXGT
         Ke2F+gL3fUx+FvTI4XCdODgn0wn6VOc4MU3kckc6uj+gtswkHWt4Ws0hufIZkZ2yR9VI
         g+8RjGVAxQhq1sKlXdMgWhuz5LkH8/aSItVset9ohF13jsupCJBa3Xy+31ZyEwefuqMS
         I23V3u0wxoMgYa1kyrB87XzCpejkx72oPixKyJ42FjIKLvqlrUZajwQhqdhwxy+aB2PO
         gctw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360311; x=1798965111;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=AD4OHlck/Dmwh0NCd3FMtXqeDzMRV1HaNrq9IWlmM0QUKMUstmJYbOxBIc3PioHu6b
         WwMVHLsO927QtOMtVww7tb0HOyP9Ryb0jJq6UM1KXWyC5mAHbFSwGFxGsSy9WQz7iP8K
         mijSN7XpMMWOhKvOZnarD9xMvyegNCQMIxkdc9Xao3siPYh0n3WtVC2OZ6kDGhxfWPXe
         uEstXUVycedksQjnnVv+2aAGvNRc9IJsc5bTEaVITRBSU5EuKb+nNccWfpPbsiVgeYIi
         1DDwvFkknj2TSjrFRnx9a+YDqxXHX2odGv9P9UtWVUvKcx3/xnbTvfVawaZKfLNN+YAd
         TQPA==
X-Forwarded-Encrypted: i=1; AL+hErE4i1ChKNUK2LrZ20LOynk+3CkQMjdISEM8hIhaF66curbk5qWQJoUK92DMp5gohYhDFxN6tgfZqDJK@vger.kernel.org
X-Gm-Message-State: AB4q+uH0vUvKm+qpTkGTIp6vAKJpZTINd8wHXKDA4wC+Vmb7tG6Cj0jK
	D4Y0u4KBADh1GgGSIRPh+ZQmREPk67fGk3z3YXGLYDYiTjy6OPQQRQEHPhhv0m7aZWDH57LLEl0
	v3+DFWMvxK5P/d0gJJPXjOn4qUYdx/xyIHu9weZTCtMe6ExxozdhfCXJIMa3axkrW
X-Gm-Gg: AZFdTZfyv53SFYkjav4xiwTNLn3OHH6tdZH+kdTXd0NLhypPhOrGvopekO0NFv51JxU
	mqbvvxzdKK6DzppwiyIimTunbFANvJlhGG+EJj+KPA3Zy7rlxDAXV1me8h6bcouyEZTvGNqg6RP
	HaE/AUlRvRxpgt2vlQhF3F5ON8OA/VMiBjmvx0dzfI+gNpvp/nF8tOXtnwyeB5abt4ZKdExA6Eb
	a4joIEIh9Yhe3HIA2377BwIC/Z/uEuCYhx+OAkAij04pxc9sarh4SAMQ2YKQMypprqxwYjFvJJt
	zrzCu0hiHkEfWDe31n/m9pUnEqgjk0YhtQb64eYI3r51Xd/6jjjvp5m7xGixBJGOdxPhK3FfCGX
	Ebjivr+VkFVDBNZ05HhWks4uStnMFUObyjy5DXhn41B47JtDVKGQdJZbHtnW3APZbG+SZqKI9Ob
	0V++ZLigIkQ5EPzeYI5OWXvPmrTwkB/OH9ruDqOSoKFFcR5WrF0r1Q3Y76Z9DPrtLdCRDc2Vhh
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331801185a.81.1798360310905;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331798985a.81.1798360310484;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:21 +0200
Subject: [PATCH v3 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f2+IhgIotBmtUgu1wwhX2iNWpBt5rFrRTRhtT5mNPeE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfEJnMX0kf/+PPUshwMMOMWCfnYJ+UasI7i
 4emz6t+EUuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1bfVB/4nBeYQ5C24JPEIsOU4j9bB3/SXtYgNvnpZMEoD2+o94CiV6SORCJoZwiICiMeumfRm5UY
 9N11fbRpuH1A/G1JCI110q7z50tOzmXNu14AwSXNHgGi/kuYNipW/OpuVYK9jOoDagst1mgCK2R
 0pWPjUN0CPcEz+9TFCdMmR/jPy9dQa50mfS19KUN3ue/ofMb0dYv0AOEr3c5DdRFIsYTGRbE+p+
 36sVJX/7s3OHEv6k+jZmyuLQdgyn3FZQuR02mL9fC1RMMtMScKWW71+tiMoJ6nx6/hmCBknNKLi
 0Be1dlf/KjOAKzSQ2cpg79tct6KjnwVLZ+mJ+9Fwuo8kIfjp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX5OYI2xc2P1Y5
 k4ohhRk7f2TPARIRCUXhIuUOPC3guRimlIdJ1W3MT9j9kWVUdLYKE9uSM+RDHf5Me/Ig7TfLyRa
 8R/Ay7v47KfcA5UVyYV0zTPTOs2RIQDrXtrsWIf6R61CDU3N09hHB62PWJS7yN+tnF9KOCBW4hI
 JldKNHkPtB5rLAxfgbfOjBJQkgkKr7heEem3shJ7E8FQgIYKzWNoo1BteMWfRrm2cE9NJwwGrjQ
 jkRvxEsxmPMLXs5GY+EXakQM45otjTC6WJ/+ZIGCfcR7tlxU/zlI6m2Eze9I6vRd3cfwShXYijP
 KxiQa+9U6d0Uv9n1mbUoDRze3QcImTAKnOaj5euOdzyyYYDRG2j1O2iGhJ2PAIG1iExWtbDEPvf
 gHnRReUq/xE8mYCWx3Z3rfRqvgKQKQW2toCnrwV6TgslBw534BEWJ7XWNTlwTPe2/a+H4nIhJBy
 Kep0yTfEdCvssQgDMgQ==
X-Proofpoint-ORIG-GUID: _lCSYAK4yvYM96XhmcM1ED1YOXbh3gpw
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b30ccf7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=f63-u-qYtE3WLQOrUl8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX+MC3hw8CRYuB
 Vv3yK4nN4JU8apgsXRRTQKBr3Y5PZQgSQ7NhYOkuQBAOaTvbOWFdc0QQmnfc4iN27QmpQ/Ajb/4
 x50IlwZ7UTfu+5hQRx6hg0H4X4Czy50=
X-Proofpoint-GUID: _lCSYAK4yvYM96XhmcM1ED1YOXbh3gpw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

The conditional for the LCX and LMX power domains matched the
compatible as a whole, so wrap it in contains to keep checking the
SC8180X SLPI, and drop the SC8180X SLPI entries the fallback now
covers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml  | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..246795a733ce 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas
@@ -103,7 +106,6 @@ allOf:
             enum:
               - qcom,sc8180x-adsp-pas
               - qcom,sc8180x-cdsp-pas
-              - qcom,sc8180x-slpi-pas
               - qcom,sm8150-adsp-pas
               - qcom,sm8150-cdsp-pas
               - qcom,sm8150-slpi-pas
@@ -162,11 +164,11 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sc8180x-slpi-pas
-            - qcom,sm8150-slpi-pas
-            - qcom,sm8250-adsp-pas
-            - qcom,sm8250-slpi-pas
+          contains:
+            enum:
+              - qcom,sm8150-slpi-pas
+              - qcom,sm8250-adsp-pas
+              - qcom,sm8250-slpi-pas
     then:
       properties:
         power-domains:

-- 
2.47.3

