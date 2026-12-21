Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861835;
	b=xeWt8O/S2Dl8/xKK/WWzJc+350HnfRm691ohUUPAU22ba9RcoCUOnbU0XCYy7rnRpakv
	 DgGhlzovjOXTUxQjl25lZgJi7MspNbvGsuOVWl7N8aRNQxR2XqyE0CxtIrqYHNN8hT3LA
	 rPDKmd8mLP6CdKfoR174XhspRyaH9MZkGAoYl194yF+O2qcQbYhyQeBYyW7ndNs81dZPz
	 LcN4mpNrfwwBRDKWliIXYS0SEYJKNJ2IN6+XQusmsmgQSPYYvPPO3q9m3kYMVSCLNEd49
	 IsywMBZdOiPL/SCr8wpED0htXboyBGZcXLcGHeuqzvPDVawt3l3n7RzOV1Mok28VthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
	b=Dd53hwPHbCEtBf57Dn5rmHREzeTviDhl+x+U9/WOPhGEawcR7tu7OqJOrR/U5L8gVftM
	 hDQGFBdf7Ri8Mcn7i7jPfmwyT9FhUlG2pLeSfGkG3EdFEvDq1n47fuTP+GBWIZKdNkWSO
	 R5fzcMtxy+nVIjrPOhyxCGL20Gl7CPl8YaBA9bf9r4uvpMPNOAQWwrqAbSPBzMuTJ77PE
	 Jd9f9swZLlVRCqnPMP/BhUPGEx5njAdiv+srTo40KxiAmRQRIe2e73bk/Jz7N9Tusx66v
	 qNp2kAzx0Oy00b18e5TB1/BWNqhEEW92GDf7JULkXW288iCP2wAnpN7g80k4yfeRCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o3p2jMo/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm8gPDuu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DCD606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DCD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3p2jMo/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm8gPDuu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVFS61289425
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=; b=o3p2jMo/iVELPyzG
	ELxLc9lxrd9ehD5NGdbwrbXvRpHKwYvPWFytO84zMKJBXQHXwJvSOAems4V862vA
	KCoHQP0guWfs8s3AG2sckU4yMU5H6ThysM2/VVfJayJ3BitMj9nV+iYAri8zLg+O
	tRoDKVkQZosEC8tO8hmEM0i1EKKBhiC8BN8a6OAMF4CbpVEY9HKFOf3Z5e9vzka1
	bAnsrvQvDi//ZU4Z1FnFRdIOm5MbOtdruVaClFiGAhbeafv6P6Z1nPSia7NMvVur
	ph2IIRYT38opvrg4LwkiALBLWz23vSTYbgdi1M1zyIgBhiOAXW/+MnvhZ6wADPEm
	LMO8Gw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx91pf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1470fce41so3998813e0c.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861833; x=1798466633; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
        b=Xm8gPDuuDtPtJavy0l14Oux7bZ+j5BQrJ2fcsPRb9u9izi6Icj3k/bbRoOuhlWaEJd
         36Qe0VHrw90xiofBfoiTqVby6KcStpZ3UIypJCQN5vyNuYV0EoAx7BmckTA1zV3LPvOv
         tNOHhELAp616TUfyJY/Ifsa8+IDm/YP30q/4ZCldOxWhNHGgd5KfCAzZlSmFZ5JVr5R+
         zUj9i1UV+dp6wQTBv3utntoQnIijxL8ukKvjiVoftdQ1fFGmoWvJaQC4f2L/RTiPxKWy
         T2JbrQdc/7Vp4d/SY4xfaYlg7qfreQ4oKIWDwmn/gjHCYKpMG1HQOrmL1XISxg6j8MYy
         6+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861833; x=1798466633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
        b=mGvqgFCY8F5+wzL3itq2Oz85eyRVluXDUejIk39uEZdu9ETSrxZLeaZcYNAKPDi2Jx
         NCSr0n9UoRzG48o5ArLBmct3aVzSBXweW3jmcNRWcMyrSZHHH2x0P1JZuaD8DNOWTeLu
         E4qTzTvSRNdjG4+Z9GJAvfdEDBPA1r3NDbnp48ITBWbkBKkPBhaEgMOgxwTxCuvmvHmJ
         EzuqDsfLEmBsLyM9BbZ65DzLCzgV5kfjSiBx/1pefw13lNfFPtQk0X8SgD+C0lWXNP2w
         quWOAORWQ4Hd2Nt3Z1yx2qS72hbAXOSjjNGL3MQ3aQNW834qot8YJudKJ0baUhmOS4LF
         6Ynw==
X-Forwarded-Encrypted: i=1; AL+hErGieqsolid0rFk3CAIM5OCpfvN/QyjDrquaCt7AEcmJzA2tSeJpgCqZVOnPYIwwpjzYvukB0aW1auF6@vger.kernel.org
X-Gm-Message-State: AB4q+uEnNzoWxz3wKxH9pDklesQA6xU943VV756gm/M3gR6ygeZRxMAz
	C2PZwB2LAl09utLrjb66IeZxdO4hJkKhbTRVHkfkAaqUAFhRXTYJxOa7KeWwSadzj7nSQLllQLt
	WaRkExrT1o5RFycPFmwx8CxTITeLUGpgXsD4s4LtMdh+wf0onPDgljgnG0tei3eOO
X-Gm-Gg: AZFdTZdYUTht/KHTz/fSPb6m1XwSoLUDiiaNuUTQKzGtlGnD8SVOUsd+tuXs77oJyQ0
	esvnuDKYmaC9eZ/Sg4rsA4lya10o4+nFly2CqRPXgA6R0P+TLY0BfxZRPRfVTnDKREb7v27YKZ+
	gVKNGTdVOG3+tBE0ljxM3sCkTM6lbUCQFpI4RceagSaFcdoKvzW3w2FzGaqv42T+kN8tI27F0cg
	3fMbHMvlN9jgdJGjvSefZz5r4tS7sD5kNUR1QH04+nKShBt7NgaK+bMH8qArg9F1Gi32eVXrvd6
	h4IO50I6yqL0E+RvANPKKUb2+DtL25Fd593/EQ91tsuYSmSNSSKFQnt8fF7rk2NyEpWkrNHk4L4
	dWtcwv5Eg28zxpuleGuV9Z5c0Z1VZzs4J2wXEDlcErsX5wZwiU9me1zWAoO1/T03DlLPTsNN/Mr
	sRnTUgsQ==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2350524e0c.15.1797861833206;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2350469e0c.15.1797861832761;
        Mon, 21 Dec 2026 06:03:52 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm171842166b.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:30 +0100
Subject: [PATCH v3 5/9] drm/msm/hdmi: Add support for PM OPP table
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-5-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2697;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bGsGKP+7o5v6vleMy0ZzTbvDvoe9zJgpJdLOZfzhNz0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHBfCJqM7OecOLp5tyA+pi9GWUDxFZHNK5Jk
 M5HbHD1LtyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwQAKCRDBN2bmhouD
 1yb8D/4ymaX6woIyngQx+TFzr+v+HbAqENpzKkL3+DQts1r0sj7VVXwPPVCCNYgUkFdd/YLnopO
 2WfbtJSNdRFbW6pNZYvZilawSMTvwnwAfhTV7vDXarAr0woeQNrcsXolEWHgi+6uLz/liz4oyd5
 hlmgZc/ljOd1LjR/GisAvswSrEL9jHwEi6Bn0kGSdbKixVZh9p3MJPkf2zMvu+GwGPaZzzP/eNj
 EXFkgRrKv3pOmFKCUrxV6i08vno9LS5BJ7MXKgO7UNzzx/XfIalksUV32814UjLc0FmgaG40aS9
 Qb11vCR7jAEHg/WKecltSgbBhYlGuobwS1zL/A8OVLkT43Xz9hvy3GWUnKHCSPrBjT1DlVK9HZe
 dhW0U02xCYxw/I7YCcmJQe40E44hjEemtrdpTzUDM9eHZk9QteNrwmvKGTRCX9GeNHFKzyEu6A8
 BjA37dVcmE0M9qjUlOeJ1smgqPDEX2twf8LbYt4Waq4gLBdo8DuF/iu1YQ7ao0zT/2djb3Pf50p
 uWmk/cQRsl/lbkgPgwF/1yq3tvFAHVFVng+IRrBYYVu6mf+7p2BagUEldPPQzupORmoCQ+qz8BP
 A7MdBXX86Y3BCP7Bjudg0ALN8HUE8z5MT81lrPYNS2InLCKnK3QUsOyIE0b8qSct1heOTc69+Hr
 qMhN8q92g5Tam3A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX44q1j8xelKjk
 4FYEnslf5CJ8coRu0CAdRleKgnDn8p97kSi+j4XsDegBO3A8UL/z9Ik8mJ9iPStpHkt73bjgY3z
 SijNQ+dUBpXsRLo5kbrh78MMtdm48jc=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: K0h9yKPnXoTi_o3kje7wa6SvGlaRJjLn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX6fC3L+x96cCS
 v3QY/9Pl/amUnBizcYnuYOm8XSb/sWoAD53U1HSAjc3nm+REK72KXo/in2341nM8hlSVQO8xS3n
 OIiiVboLpJ7rSXQYW7sS3BpF5vwTNmoGHGtNTJz35yrnBocpYpX5GJdwd68Yt7VZOy/uo03UWCD
 Nk5EgRsGAjzylFSjb7r035e3d4MRVAFcAb894tZr4bo+SscKugRBDyOrUtFo+1kDRd0Gja6ll+g
 ncDF1kskLv9Fa/CcKuQnHwxJ8jaA053NO0cylaFO8puydZqFKsZ3+itKxm6u0+V6umnmIBRp53q
 LnioYBulCUtOuERfL+dxjp7VVun6ORN4H1rNkSlbe3yPUisEuWcRbfxDhWVcb8zye2fPpnND2r7
 8MYtupIT8tFA/CHud14uxeaNpewZSNWD7QFKjiqIkV1OoEyHll+lGrLrUAxwwrGIOE0dv++IwTi
 98SZiwyNPJPnHTW+SSA==
X-Proofpoint-ORIG-GUID: K0h9yKPnXoTi_o3kje7wa6SvGlaRJjLn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Allow scaling the domain rails with PM OPP, which uses the pixclock
("extp").  This allows proper votes depending on requested HDMI pixel
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 21 ++++++++++++++++-----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..45815d59189b 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	if (hdmi->extp_clk) {
+		ret = devm_pm_opp_set_clkname(dev, "extp");
+		if (ret)
+			goto err_put_bridge;
+	}
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV) {
+		ret = dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index b5f31c9744c2..ac60afdad2e2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,18 +31,26 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
-		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
+			return ret;
+		}
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			return ret;
+			goto err_pm_opp;
 		}
 	}
 
 	return 0;
+
+err_pm_opp:
+	dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+
+	return ret;
 }
 
 static void power_off(struct drm_bridge *bridge)
@@ -62,8 +71,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
-	if (hdmi->extp_clk)
+	if (hdmi->extp_clk) {
 		clk_disable_unprepare(hdmi->extp_clk);
+		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+	}
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1

-- 
2.53.0

