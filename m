Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134519;
	b=ynvw0uuNNdbPOn2fTzgVERPe6lZFjZA3aePzk2HtQKrmFczKYYls5O4sL81Fv1GNkLVo
	 VMrnWRailt4v2yqDzJs56CfaCh5benH5w02SFbrpmefHGPLt1SxtN7fzIBWD5aTljBpr3
	 +i21/gQhUnz3sEVaLOGlWh1QQInXdzLLpO193Y/b1lnewTB89d2hm1yavVuiF/531Qlj7
	 Y+4nV2txK1vfN/aPHNX4oJ8GK5ChroOeYAEAPAW4IA/PnyGgS34SXLlMyuX99TpleDOuP
	 0QkWwZKbdgKCRCxyQ2JKsoST56G4ynMrMrw/RwI1y/UDp1Gl+1sJRn6hCiscHVF4GfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134519;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=HQHq6EmTlMtt4VV0xG975WZ3442Y2iPSCe6T743sBDY=;
	b=txkvnyYscMO2hkN6c02Rcv2oz6oJaL7a9CRLBINNoVWY4TP9pGGSRfXpfH2DwS/q3G4T
	 enAeW7K/WNYv7Pe0gMs8UGcCWjAtr9JsyPURnp4MBT1FKq2Hu8LRqDYF2EZliSb0vX+Mv
	 ZRLN7odZ4ysuozJktKbvi2Egp+6EndGY4s6PAcmiAbtQ5uR5XPRPMTVAWEIAgr7Z9nyiD
	 kjwlb/S8j3QeFQridyMUAUcz2NMgrL44rTOd4FX/8zS3gOjARSNfs7Jbj9FBcw9QVajvO
	 O61QDYApKalncqtGnD6yelyecsA3VV2sQqFXJ1h9bBXFKW2YQbTGR3m+wlOg6u2zykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y5J5o81B;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mgk3vcl+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KIxGmyMY;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="eFN/0XyE";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5835606A325;
	Tue,  1 Dec 2026 14:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5835606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y5J5o81B;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mgk3vcl+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KIxGmyMY;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eFN/0XyE
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C486622274;
	Tue,  1 Dec 2026 14:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796134517; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=HQHq6EmTlMtt4VV0xG975WZ3442Y2iPSCe6T743sBDY=;
	b=Y5J5o81B8tJCuJPmw8YXvl/U7B85JSekCU3GT+qG/5HAJTxvcQEwNEycDxH/a1tH+x31gp
	zgExSxl7yN1I17qM72RA/JzPxaxFTG4Nw1GA80c0c1MPMIHbPtWB0jVg7DvSOm+36oqUjl
	YVf/dqCcgRVYeZY+GZ48A3N/EwuoNHY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796134517;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=HQHq6EmTlMtt4VV0xG975WZ3442Y2iPSCe6T743sBDY=;
	b=Mgk3vcl+o8DooNP2jm8J5/zieZD4evo8onST9cpgfA2XFyhf2HF7bDP040dgt/zamzMtOh
	noZyEQ4WxQUKT9BQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=KIxGmyMY;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="eFN/0XyE"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796134516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=HQHq6EmTlMtt4VV0xG975WZ3442Y2iPSCe6T743sBDY=;
	b=KIxGmyMY/qv+KroqATq+W2/2z5qo6Bh202048VIB+jE2ZlDRwIb/vsL6ptqFcKuWNe40vs
	1O/RUQ+KPPw3gtz5bjlLT7fVzOD3sNYum0A8am6dGYBny5kJdOyNktyHvIKU4EwmCsa8n0
	IOkUiqY+TeRABvL3nNboTLgsSOqGndY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796134516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=HQHq6EmTlMtt4VV0xG975WZ3442Y2iPSCe6T743sBDY=;
	b=eFN/0XyEC0355VJDcnpa6fg4sgypRFmextZ6aJhGjMhYNtuotzDByuGE5Ygut4n4cV5Nt4
	8j93vBi9DDB2HPAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AE869134E9;
	Tue,  1 Dec 2026 14:15:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LSx5IXPWDmvHPwAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Tue, 01 Dec 2026 14:15:15 +0000
From: Petr Vorel <pvorel@suse.cz>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Petr Vorel <pvorel@suse.cz>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH v2 1/1] dt-bindings: clock: qcom: Mention also SM7225
Date: Tue,  1 Dec 2026 15:15:08 +0100
Message-ID: <20261201141508.70243-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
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
X-Spamd-Result: default: False [-10.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_CC(0.00)[vger.kernel.org,suse.cz,fairphone.com,kernel.org,gmail.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,devicetree.org:url];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -10.51
X-Spam-Level: 
X-Rspamd-Queue-Id: C486622274

SM6350 GCC clock bindings are used also for SM7225. Document that.

Follow-up: 134283324d404 ("arm64: dts: qcom: Add SM7225 device tree")
Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
Changes in v2:
* Mention SM7225 also in the description.

 Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
index 098a108b81234..317bd8d71191e 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
@@ -4,14 +4,14 @@
 $id: http://devicetree.org/schemas/clock/qcom,gcc-sm6350.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Global Clock & Reset Controller on SM6350
+title: Qualcomm Global Clock & Reset Controller on SM6350 and SM7225
 
 maintainers:
   - Konrad Dybcio <konradybcio@kernel.org>
 
 description: |
   Qualcomm global clock control module provides the clocks, resets and power
-  domains on SM6350.
+  domains on SM6350 and SM7225.
 
   See also: include/dt-bindings/clock/qcom,gcc-sm6350.h
 
-- 
2.56.1

