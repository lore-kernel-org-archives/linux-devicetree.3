Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134074;
	b=fKRcw7jZlB9Cw0JNc9vs66UJMtC3SgjRnlji0sE7J6NS6YmS/BE7z5bPCC8UEb/fdYuY
	 dQcRG1j6Mo5l7r/5Jfh6dQ/oGmz2I6vNt0J0HWXzWkzmWgiFd8XMKcdPDsaR5Nv2/Q+Qj
	 05ekcvKhSj+Vx0U3Wx/s4qVXZGtI8YGeMpWZ9ThtdmfZEuwfG66g73PBs8aYIFYucVF7B
	 B39eV6UY+ntKaDax7slaS3cpCdUE4OwK3/XZMWvDKKFMFH0V11ztLpQFMREB+dvrr4GWY
	 Hy0fB9A7Gb0yUckvgvN85hnwC7rq578bg4iaPBJlvlWGTISVYyKKmAD0bACQzZks6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134074;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=uzkoOYSjTLiLFjIMg1J4KDXdDzWCiWpckLnEMyVv5rc=;
	b=EwYYdpLcfq1Jxt8Md+w5kELszu2iyRf+WVek9KK8+ncQlg2/55DOPZSvS6TLF1VzAR86
	 AiHiIZqZ9YfaddurR9jZyduksZNS+9+WO0gpfpRSxdujLywt8WfGt6GZFBAX3dju4TgCA
	 LLzKv5yOKeXCkVmzl6fLKQerWeJLlkxoORk/iyYMumbJqFv2lktYhvUYIaEYKgGUvggr2
	 OUHn3+ANzedFbNFU6o6K/JWFJ3ou91f4VMwNBLuX1KZ7zIAG7aQ69xoJSEJX4kT7kK1yG
	 kK+a/Xhxspu17gOPqtRfvwpftbpqfEAyn4jx9UPnFmXfrjAAQEG2riTzUd+RnrMrgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zHvT1vC8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LqCxG9T2;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yE8BmozK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NCaRvG+1;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5063606A31A;
	Tue,  1 Dec 2026 14:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5063606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zHvT1vC8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LqCxG9T2;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yE8BmozK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NCaRvG+1
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0D1D71F834;
	Tue,  1 Dec 2026 14:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796134072; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=uzkoOYSjTLiLFjIMg1J4KDXdDzWCiWpckLnEMyVv5rc=;
	b=zHvT1vC8EwI3B0Row5wEcPw6jgmCTM7LKMg1zmYUlpgmnaeot2ufVBDfSeAEMrF0A3OKXL
	zom7pgJotfBs1ZJ8gnPAIyqvo4q4v2AyBInGjEeoBGzCKBk4x04r1C07KUNyhHw37Rji7x
	yLZwkHr4DKAffLmRrBY7gduj3BnYAME=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796134072;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=uzkoOYSjTLiLFjIMg1J4KDXdDzWCiWpckLnEMyVv5rc=;
	b=LqCxG9T2E9GAzqWxktL90O/sf/Yyw/dIfL7GZ+v510/vfkoe8QQasPflTLex9iFZECzvrV
	cM8uKXsgaiGWysBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796134070; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=uzkoOYSjTLiLFjIMg1J4KDXdDzWCiWpckLnEMyVv5rc=;
	b=yE8BmozKoonCnutzQBd/1HkpR7erZAj09PTMLlbAOSlbxyTSnYVRYhuEbAB9Y5ce5P7SpC
	BdW4ZFdpUfUk13G1rUjj8kuiEtYnUpuNnW0P6LqzLcD7AgTyP/Z2t4RUWIGp4IU1y0OCif
	h69O1biXpU1Ej3iugwCWUAtJUJ8LQ94=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796134070;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=uzkoOYSjTLiLFjIMg1J4KDXdDzWCiWpckLnEMyVv5rc=;
	b=NCaRvG+1xhMSiImIYomtB/4eSPieeIzTRlx51JlwrtjAcCDyxZTVjZgyDJ8Pw0W+V6MJJC
	G6STRyAaziFtv/BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BBD89134E9;
	Tue,  1 Dec 2026 14:07:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1D5yJrXUDmtQOAAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Tue, 01 Dec 2026 14:07:49 +0000
From: Petr Vorel <pvorel@suse.cz>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Petr Vorel <pvorel@suse.cz>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH 1/1] dt-bindings: clock: qcom: Mention also SM7225
Date: Tue,  1 Dec 2026 15:07:46 +0100
Message-ID: <20261201140746.69096-1-pvorel@suse.cz>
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
X-Spamd-Result: default: False [-10.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[vger.kernel.org,suse.cz,fairphone.com,kernel.org,gmail.com];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[dt];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[devicetree.org:url,imap1.dmz-prg2.suse.org:helo,suse.cz:email];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_SEVEN(0.00)[7];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.30
X-Spam-Level: 
X-Spam-Flag: NO

SM6350 GCC clock bindings are used also for SM7225. Document that.

Follow-up: 134283324d404 ("arm64: dts: qcom: Add SM7225 device tree")
Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
index 098a108b81234..faf41a1fcab65 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/clock/qcom,gcc-sm6350.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Global Clock & Reset Controller on SM6350
+title: Qualcomm Global Clock & Reset Controller on SM6350 and SM7225
 
 maintainers:
   - Konrad Dybcio <konradybcio@kernel.org>
-- 
2.56.1

