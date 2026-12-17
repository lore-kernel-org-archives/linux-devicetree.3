Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529656;
	b=hg0wZtIocjrxEvAqYby8RIi+7RoHaeV3X6rmhyV9wslSacoYfzv5aqn+zADIZIrozE64
	 SW28pXl7nLeZn7lrLBYAWnF0pWAI7B/YF1Qb/Wim5Khj5cqKY+5ufyfQFdI06Hk8ys4CI
	 +nC/95gR1vc+90SapXVQDf/G0dZSuu4Tr0rppx2KPuVku0bl+x7tH9Ql9xFjFNZZ7xsHv
	 DZUrz3EL2Ypl1d/iuuMyoWo8VSCWHTY2nAoEZNuNBy9aCrGXUmMRkcmOWyMaxl1DJTM85
	 BjVzpGSYCfw3U5n1VIL3iaTppaCYOgjY1aNVHo79uAgkpjTOe41SmoEXmlv5950Z1sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529656;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v8FPUFmSCxOurV3fJMgn72ni0pi6s2YETd5w5oq2LpQ=;
	b=UNmCm/tBDiCJ0f4aPY6qs9nhoKkwS1ljB9jaeg2aXrOV58thodxgzQziuf+hT4AHhVla
	 x+l4RBbJQCS05zX6zt1E6CqLDlogWngF+GzFIx0M6kcpuiD47hZGhluafeA/ivFYIl6Vx
	 ITHlb71LKcFLdrbAVYzmaqsm6J2YZCGyVA5fVsi+n6Uo66egGJ0SsEyDSaxLDaTjw/aIe
	 qDMO32BY3Rl3N0xKu2GkrZzYNtn4a76s5nXElAXKKG1CspyMEPo1OsgYLCLQmR2gKg6uh
	 EhaWk7iE3kph+lwUhHmml5YJBGsHk408wMkwItL5Yl4aq5FJaoo6ChtgPxlaFfkUpPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VafAowGn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612F9606A683;
	Thu, 17 Dec 2026 17:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VafAowGn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797529655;
	b=L7cPNXe5FCLjhQuAH5N0tBMSbVhxXVIF4Lit35a2XZQhZSItuMFlopUYuqsSgL49XiP/
	 70LTK5S+KOVN/uZ+KChV/G2E/1Pca+6E13HKWjOEqgK7SQcSVFGgfQj/L4swr4X/P7AUJ
	 NfEH/2V0e4YHDUscCOetaqcfasx64yuvnBYcWUXxESbAz1I88seDTm6LQnEjfe1wLOdB5
	 i5Jo9WJevjpatd3wytNEU7UcHtul7WX5xeHLqoSehYwahO1daRRzO8WVt+v6vzEooU9bH
	 9jq/zL4t5TfQgx9Ju7bh57N3YfxYkDXyCJmc0Yreloo342DCPpptjAkQGCkG6BpvGog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v8FPUFmSCxOurV3fJMgn72ni0pi6s2YETd5w5oq2LpQ=;
	b=i7VWTHnj9ao6pUwK5B2c6ATgWDlEusUR1b7jdMXbORc5zVNk0JU8Ozb1NqlMQaWMDKxv
	 seC8t6pnrYPB/Fn4bKWE2wtdDP3+/7pVUO6s7K+GQ7XEuJlSviGMGv90YulJDqD2gg9Eu
	 7SyB/PQH/VNJ58ydlojQTQOBf1wIMJzOYbFNNObx6isfsVjE28an844sraf/LgeO1TZ/3
	 6meCIlHHml2VR/CdGgrgorL87YvPvxQSLVz+SubCMAEVBAU9aOpJFmgjLi0qbADoIziFs
	 ZyulnCo2D8cANgHJF7F1bCzpRaArqNId5hm2UAaTNofQrk0j9dXGuREIkiiOa8LgbVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 577E31F000DE;
	Thu, 17 Dec 2026 17:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529655;
	bh=v8FPUFmSCxOurV3fJMgn72ni0pi6s2YETd5w5oq2LpQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VafAowGnHPSVBSDI0vtwOvf9LjwJwHMUW/iNRCX4shwSHh3ZIXa+Q9bFgV57f1Fd8
	 PMX6ARtZPA6ckuj4Vk8V0eO+SU072rJ3FNTsC0BbyRk/Ed+6uNStW4hCP5kMRek3Dz
	 SK8+1M2z0VRnu/UUmPf9hr2KvWVKaPGYQopLcivFqxrzrVJgFrhprycTnNJVHG4l4Q
	 UG66LItiyXRm13zSXcXNkBJpslnRrtyUbzW3SMpvE97r6Xi/oJiesToY/rA4Jvt98B
	 PGzuC4kVrN9vspCSuO8JEgxsNVZvr/PJ2E1uzLOeMElOAWtSsMtiQOXW59CYB6LUCF
	 QAlasb8kLbmbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7EC441196;
	Thu, 17 Dec 2026 17:47:34 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 11:47:34 -0600
Subject: [PATCH RFC ath-next v2 1/3] dt-bindings: net: wireless: ath12k:
 allow ieee80211-freq-limit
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
Message-Id: <20261217-b4-ath12k-of-freq-limit-v2-1-8aedc1cd6c90@gmail.com>
References: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
In-Reply-To: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 devicetree@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797529653; l=4036;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=J+Vs45lpdC3OaegIlB8EyF284N9apCE9C8M0gJ8PYMg=;
 b=hFi3rcnbW5Vq+v8CK9WHvXjQeQxxaCilLbu3slQbIioWUjeaq8s882rehrBqTuDsEerc80PYv
 HXmTVNAUMKACiZYyLQDk9JFaqvRBew+uPFY87SMU2EdV+ZhDjUjdYXw
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

The ath12k bindings do not reference ieee80211.yaml, so the wifi node
of an ath12k device cannot carry the common ieee80211-freq-limit
property. The bindings of ath9k, ath10k, ath11k and mt76 allow it.

The property is needed where the firmware and the board data of a
device announce more spectrum than its front end serves. The case at
hand is an IPQ5332 access point with two QCN9274 cards. One of them is
wired for 2.4 GHz only, and its board data announces 2.4, 5 and 6 GHz.

Reference ieee80211.yaml and allow the property in the four ath12k
bindings, after the resources of each node. A later patch makes the
driver read it.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml  | 5 +++++
 Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml      | 5 +++++
 .../devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml          | 5 +++++
 Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml     | 5 +++++
 4 files changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
index fa64c8aa56f51..bf4d05ab09fbd 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k-wsi.yaml
@@ -52,6 +52,8 @@ properties:
   reg:
     maxItems: 1
 
+  ieee80211-freq-limit: true
+
   qcom,calibration-variant:
     $ref: /schemas/types.yaml#/definitions/string
     description:
@@ -84,6 +86,9 @@ required:
   - compatible
   - reg
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
index cf3e1fd99c12d..47e9308966857 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath12k.yaml
@@ -27,6 +27,8 @@ properties:
       If present, a board or platform specific string used to lookup
       usecase-specific firmware files for the device.
 
+  ieee80211-freq-limit: true
+
   vddaon-supply:
     description: VDD_AON supply regulator handle
 
@@ -73,6 +75,9 @@ required:
   - vddpcie0p9-supply
   - vddpcie1p8-supply
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
index 18cd91e2728cf..570b882f268c9 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ipq5332-wifi.yaml
@@ -150,6 +150,8 @@ properties:
       - const: q6-caldb
       - const: mlo-global-mem
 
+  ieee80211-freq-limit: true
+
   qcom,calibration-variant:
     $ref: /schemas/types.yaml#/definitions/string
     description:
@@ -210,6 +212,9 @@ required:
   - qcom,smem-states
   - qcom,smem-state-names
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
index 96e1646205740..43703a4bc48a0 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
@@ -56,6 +56,8 @@ properties:
     description: Phandle to the MSI controller.
     maxItems: 1
 
+  ieee80211-freq-limit: true
+
   qcom,calibration-variant:
     $ref: /schemas/types.yaml#/definitions/string
     description:
@@ -115,6 +117,9 @@ required:
   - qcom,smem-states
   - qcom,smem-state-names
 
+allOf:
+  - $ref: ieee80211.yaml#
+
 additionalProperties: false
 
 examples:

-- 
2.43.0


