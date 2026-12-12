Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108778;
	b=eGnKCSJUkNSHG6zUllK36zeU6JgUjjsvnNapssWPP2DZ/N50r/rCutilFmsSuHXl98fd
	 iljVAM8IqjXQfho1uPSscRVPcnkI7AmQuTSENIMTldouiyWfS5XB/2cUyXWrb0ICfDMDp
	 OzcwPWD5eihdmpfJnS6EXT5pXUpgcuR5dGvVUb7l6gcyUsJV1AosyQ8YTIAEQ11z6Tm/W
	 g3mSRafEdxR7wSZc0m47Y5zyZwjkjca2UpBIdDyARsAB/Fen1PMla26jUIZ5uFZapJhf4
	 kKXi7LouxliHLDE2NHXeW0zP65azzAIvwGvZh5UcW//rWmlmd3W0D4W/rItfKqkwquA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108778;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=Pk0ejZgd35s0Rb3NzMdHbNbLfwRtmbKrRP+v1d0XiDU=;
	b=4HHeN0Debvnk5t4JdXQ2mr/DmZbkkjaqypoX1Pvq1TzKWcvTDTyW0aS93c1y0I+t5zzz
	 odfPvVem7D+cdzOgiSOJGAd3PI4nHtZGgGDQsVnU9nfVpn7YT9ZnmsMxay35mID2c+Pvq
	 GUWIwRjQQ7d5Cw6sH2hA+Futy/ILMxXnUsPdIAxGwa8zciykrJ49Mx/gfJf89EMZwJDie
	 MtCMRbKbBN/yxmxwISR80RwXnkNCD1lRUZun9NAdDRfJ+Rdo1+KieT5wHpGbdiqn7MRm3
	 MMocxLofCilJImAlmgkrslzh2OAks5BNJfmEImqpwPNtj6uulVT3M5FrLCfgjo0Lhmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UxpjrVXB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57307606A31A
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 20:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UxpjrVXB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 167356069F
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 20:52:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -3.149
X-Spam-Level:
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zwXg7xG9F2Gc for <cti-tac@lists.linuxfoundation.org>;
 Sat, 12 Dec 2026 20:52:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6EAC60631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797108777;
	b=FYL0CcLANe7Dmmh/ImjTjxmg+KdJQEhmVpIqf+WtSXbYplbS07TJ2YEQrJdpapAHwxTQ
	 pXinU0KOlMkPdAnrAtS1W3K4jleZiOoK6mf9BjSIyXjVe+tBc6mg/Dx7F7Jk2nPxzC1mM
	 Z1B0vMJTe78VDCB41TTMnlhIZEto94oONdjv+DVPQUjhot4JJ/Uo3TPRJ2fNI1lZDOY0X
	 kccY0G8qq93bBOVgV88Hrq/pSKniqXi/KTUv+OUd3ZqkVrnC+8S5AaazUpmj+RHHi3nJM
	 NO4TdpiKVOzy3Gn/Tz5lpDrPpIoZE++XO1GHsSCL2bBI5qgdQJkObb2pYhEUOAZ/kKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108777;
	h=Received-SPF:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=Pk0ejZgd35s0Rb3NzMdHbNbLfwRtmbKrRP+v1d0XiDU=;
	b=AO+KUxrpFjWD75TxsG/KbwuhLRnagDQdMczuPdlh0I9A+UDBgDq3jUw25iTuZ3hYL98M
	 M3SGKBTUGjjqJEGyn5jfAASYfR71tfl/vi+l4zEQE/fkDjS2q7zG2cK2BxSfhzpLcqxyK
	 x9M/nI/zXiCHV9EBtI0HIYXNx3O3vikGLiCk/RgKev7Aj+Dys8cYWJHfqrAFvbJK3DN8I
	 5C51qK1C7svnTo2WvDuzX0vWw+F8mqeAf5ABZ62TW7e76ADsLMAzdoZKlxr2KRF71iip9
	 uLOoe9mCPRyRjDxY4J61HPoe8jQOaEuks8kS5dyneao4RHKals01it25wVonRrZ3O0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UxpjrVXB;
	arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=carlos@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UxpjrVXB
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by smtp3.osuosl.org (Postfix) with ESMTPS id D6EAC60631
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 20:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797108775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Pk0ejZgd35s0Rb3NzMdHbNbLfwRtmbKrRP+v1d0XiDU=;
	b=UxpjrVXB6Dzn0MjnKPVGYDY7AcE4ZvfJLkG21P+Zj6zqdCyIx6HmF4hnluV5+8x2XtOVmT
	eoqkQX90/7ah0nfNKVr2R1AcW5Ovo0SJPhqyBkmP/zOLYB0mAKICJx1gbUrZY8YYH7OK49
	tfh2YthxkIRKEX76PrcJV6DyPtZw75M=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-631-mljLvO78P12mOA3bbTDPfQ-1; Sat, 12 Dec 2026 20:52:53 +0000
X-MC-Unique: mljLvO78P12mOA3bbTDPfQ-1
X-Mimecast-MFC-AGG-ID: mljLvO78P12mOA3bbTDPfQ_1797108773
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so342436285a.3
        for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 12:52:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108773; x=1797713573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pk0ejZgd35s0Rb3NzMdHbNbLfwRtmbKrRP+v1d0XiDU=;
        b=mZuDg0YDSBr424k+edv1A/Ny6450ovxZn70WRKJw3AL+PMEvzpyj/UM9dbTqDY5mAX
         zrvuGv9ypCW0ap9HOxIFupgFa0UdOw7rJQA92wLbUwmcpZ9bxUWrwe9gmIAMC09QBGva
         cYQdNBemC9eyZLfFgDxV5qb6DbWaT7ejdoBsS2eEWCywkINY9TfOKJ1ucUlmOjDCz+yK
         yazhjw+jVK46yT+5pZ9kBNJOQNj44Al+DRNzrWvWUvb60sNaliPxeH7t4yRp3Ee2Y7QA
         /bPeg61rv+j8G1Cd3fXA00p/UwEA7tMm4ErkspB7v6BCJmLVPd1WzIeCQqGDILuU0Ft3
         xRgg==
X-Gm-Message-State: APuU4Z+/etnem2wy6piQ71MIW479cHQTn8qiogcOqI9l5YS4PcSuksAK
	ie9s+77i0+/8tmzas3mXNgr1Ju3Y6DPMSpl2jBpsG0/A1Pxfpi4IGit1CXYvIB+Ga4beXvwshEA
	/ECnW0nRE3tXRM84vsUO1bhAo2Szg4CHumyTYPdQsBa527LE7/0Rk8QPE7jLR+xO/lbC0SxYOpC
	oxC5da1fUNJfVBEBdy695Gr89ma4eMCyw/sb9WhhazeBCfaUiBNYrEXw==
X-Gm-Gg: AZFdTZfFBOWz9mHD/QuvUSMYwc7st73JucNYNn3Ue235juONkWRSOkgRXEjmIvTBi8G
	lgLzgcBRTCbdFzSyG6ypXgKn1QlHF3lChLNl9YN45IjNy8RqFd043bBcjX3YgpQnAs0dFmMY6sI
	knUCIq9bMXI6S9L3oDXEFFZAv2uKL5S1PtyaDXVcPg5ly/mNSHkM7X7T4aU4ITuy6bHEnR3Ko2z
	ErNR6ytJONES1RNJJPeZ31NMWBjZlgKioG4Cf6bieqWKvG2sfs4B4WptQ3A90vOXbPGxgcuGkVH
	VDPoTrReg2oCb1T4402X3izJZYzk8v2Z2gZAIbfLYP4sxLGzQ0R2dnML0MeNlEdBWzJtdblBxWk
	pca//alMkyx0TFEjvo5UEVRuMAQw3/b659z1JwNuxEIIH+IZKLtsExU10OV64BnSRcVKHgVFPJo
	hHZHwLBfOb9ldEVHUS6drZUfrNbsZPoyPsoHJbI8MMP+xgn5WZ/8ZJdYLpDS+NWL64SZEvj3un8
	Cu91g==
X-Received: by 2002:a05:620a:199f:b0:94a:10f3:869c with SMTP id af79cd13be357-94afdee112emr425982685a.55.1797108772822;
        Sat, 12 Dec 2026 12:52:52 -0800 (PST)
X-Received: by 2002:a05:620a:199f:b0:94a:10f3:869c with SMTP id af79cd13be357-94afdee112emr425979785a.55.1797108772250;
        Sat, 12 Dec 2026 12:52:52 -0800 (PST)
Received: from codonell-thinkpadp16vgen1.rmtcaon.csb ([198.48.244.52])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405708b65sm1294816d6.3.2026.12.12.12.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:52:50 -0800 (PST)
From: Carlos O'Donell <carlos@redhat.com>
To: cti-tac@lists.linuxfoundation.org
Cc: Carlos O'Donell <carlos@redhat.com>
Subject: [PATCH 1/1] Add second public key for Carlos O'Donell
Date: Sat, 12 Dec 2026 15:52:23 -0500
Message-ID: <20261212205244.214624-2-carlos@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212205244.214624-1-carlos@redhat.com>
References: <20261212205244.214624-1-carlos@redhat.com>
X-Mailing-List: cti-tac@lists.linuxfoundation.org
List-Id: <cti-tac.lists.linuxfoundation.org>
List-Post: <mailto:cti-tac@lists.linuxfoundation.org>
List-Help: <mailto:cti-tac+help@lists.linuxfoundation.org>
List-Subscribe: <mailto:cti-tac+subscribe@lists.linuxfoundation.org>
List-Unsubscribe: <mailto:cti-tac+unsubscribe@lists.linuxfoundation.org>
List-Owner: <mailto:cti-tac+owner@lists.linuxfoundation.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6r4-T5t4p6scwPNK2seTTM832SeFNN_7vEjzLuGoy9E_1797108773
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: quoted-printable
content-type: text/plain; charset="US-ASCII"; x-default=true

Second public key stored on hardware security key.
Signed with the first key.

Signed-off-by: Carlos O'Donell <carlos@redhat.com>
---
 allowed-signers | 1 +
 1 file changed, 1 insertion(+)

diff --git a/allowed-signers b/allowed-signers
index 14647cd..2c9b9da 100644
--- a/allowed-signers
+++ b/allowed-signers
@@ -2,4 +2,5 @@ konstantin@linuxfoundation.org namespaces=3D"git" ssh-rsa A=
AAAB3NzaC1yc2EAAAADAQAB
 siddhesh@gotplt.org namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAA=
EAQC+G9IIstq0RqX9FijCU3w+CUuY/FU60sqUUd3kUVq2cm8iQBSCkphlMww5PYeTvZu5hPo0zx=
Mlt5E26X27cmosmpKDd77ZKYm+4H9hVX7zfjgOh/2cw1FpfKTa82P6NMma0YN0BR7CE5pUhhIJN=
0/hjTifLcT/6BBih6dcLT1GCXgfulspMuQVjurlemWJsyswgpXJfLmaN5VR69OxpW93KbHtGkYS=
rGQjADmJmirAsfmaAAm2SgcQt191rIouFF7hrEI9Y1xD2AO/fSxyoqG6s3P3uQ0/bHx7TlEJkHv=
CvqqibtvP5U5V6V9LzJNVyYVv9w6zwmhDES7mMGGGxUhgwqjnJAjB0LeuDXcJNCYSdOIqy4F1fI=
t9fXSMGB2FAFbAtuuIF2Sg55I16ti+yLYfJ3yKH5MS9bTlrl9Lc910VUjRr4pOJAT28WOet7h7z=
HQGmVAJKALQP1e6Z/X1b8VueC83Z/BeKbxuLXgpKMvo6JWz3vB9dilWfAWJUrnabMmMJhRBjtH0=
NBEzEW0HdcKRFN8nLI9GtIHhEkkheR37Nm9fWV4Nj5MqgldenxeAipOLN8A2ulddFGQ3cy4RhjL=
ybt1YNRSjZXnQnUXMvhntMe9YXxeVzSpAUsCeQ5L6T0KJ3A4kfb4oX2lR6X5n2k2LQYWjYArzA7=
VsWLuoFb0cAqsj/jec/adJodXIXI5IYySIJOTfW6s2aXJYJdjG30WNWclBE6O4gUCOT4DkYNAur=
1YZ/L1IhSWKP/d7HHk83DZkAjz3oEnEf+G5gcQnSpwLrLTIu3atMwX6EHb2VKHcHpufJ+x+inGK=
Q7XTkXXxZ7iHiqlcSTwXApRl2UqcZarABvgjeyDlzRTTfiCdunaKEWPpj+BusLhyEjhhOqTer5v=
Gkp2Eu+F45qEA6hxQB5CvpEtkdRNhV8UoFNchDGWMlhdN3V01hi82CfeX/Xb6rQPsrGXM5F/p+z=
46syhrQ9cZszftD8MjrVD6zPNIm21JeKsqev1BzNPJ0QCSLrzfdEspowTK2rr/e1Ig3SxtJhWwB=
uiY+SnATfJDeuJ5N+HLDHVgI+SgK1aAOk31GVPvJk1KcWm9ELyHafC2qTaq7cTHOpuGOOKnWhoS=
SreAbUmiGU+U6a6gJlAQqffdlvzFlKKb6NdpiTkITSKCG0B+j1oPYsGs1Vk4T/xs0IAhiEs3qh8=
CpvV7dTzK4HfBL2zDREiPAAIt/1v49BPtPggivFeuZnpx5HUt07z2CQgPWtYna2jlIHkfikpV+o=
6JqFWM10jz/Px7ASxUby11NwkMo8tT1jl8R5TEOVfV8MLdUk/vjKOsc/dKIoMXwBB4tPj6VEoOe=
SiZSiIqUfX/VsV2SHJR siddhesh@gotplt.org
 josmyers@redhat.com namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAABIwAAAgE=
AqMVeupeIp+DfCS23ae2NJTOAY9jaDWRBuNBcbsgwdzcHBvkS9PRkSm5AuYL04eL/iKmY3wQDC0=
8f8qhtUqJcOxbfKT+wQOuMbLFnMFkjQ6N+u6OZNco5ruMUfDAMOJPSObomq9P8+pW0RBKtDDvaf=
jObc6HNY7uezOxXMy7UU+UHLdL2nkFO/iT3gVVWwhsCw086lUmHfiKQy1D7M+ZndjmEqer6olk6=
HJQReA+2w78x6TInDYXTHeO6weyEXeiMmp9gAo0GdEXWplLJ7ULgWFlGGLfSLPZPapgZfL8B/A/=
BnhHLs2QL0/3pqacXlI52x8v8BUVpofRR4cr6PKQmO79oHZwr8HACf/OTf8xktodDh+QEYizwlW=
mW98nbBMPn4k5xPPx+tnB4+LBTreq1dFuKPJ8DEx3/73mDqVqMsi/SDrhjLqjGZfTgKmLG2qQrl=
L/EnEPyWayxsRINZEdERciMFkauvDlJoRfz6BwnFhsWubw4W7Fypx5H0f9AEn9PPSoNnh3fRapi=
NK46sdQerLlzW+/CJvVD/2LRTY1hTdjvosgWAJk2KT//WOWDHr+pchdGLdtGsX1rnyxDyuWjvyg=
5SLWIAC9NXWbrKJql+KMxGh7JISgexVY4kf41fatyxaCVyQN+HFd3W6CZiRo11uZWe0y2BTVR+X=
bS6y9YDZs=3D jsm28@cam.ac.uk
 carlos@redhat.com namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACA=
QDguD5FgdHyyGZptMSAD2UykVWBJo1h1v7mPabJTWDY2fVtlyFG5cuURQ9t80ktenWZOzj0tqWe=
ihoBiC+zfJ5geR3rOLciPMI0YnAFTXeownHHGmP3q3I0YorXYacnFhtShHNCpYDpu8ScFiTowqQ=
rh2d/2C6N+42OyYDDJrB2Znv8uiORmHR2cYLpYaR3G3B//Nuc7qFO7miK9PAOT44AfoGlZBDEAZ=
LYRaLSNCjfsptekxPd3EEpBv1p+iEt70qK+UMemtMfVa9CnAv7U2eQM6JerseBd/Nt3fO5thCzy=
gga8WKMvqphIPr8shWAJmOmy7BQwZha8u590BI4ECqAlG9qBqdLyglyQcOOj6AOjGhvB3IQjiuj=
j8PsrvF9Opy1cZSPsGocoyNJ+9EWFe5WszwK7B232Ul0OLbQJkG5UYqNecmRauSrqmlMxfq4KIl=
f+g3tkWjFrrigPzGcr2KF3zOrENUV919c2JXhfwMor0AvDbZv7MK8ZfWIlJIMB+dpy8eYYK4yUw=
ZffOo6FseduMdIqsTrfo2lx+iEeSXmCcbs91Gti0xpy2hqkNvO6h+b2aPCGdq6daA7ZqzMxpvGs=
x9HKe6mDPFxlT9pwzM0Hd5f2/Q/1triAnVUxEthLLPv7yxF/tkT+Fx9T619P0V/K/nBXzc4BDAs=
hETdl+MDIQ=3D=3D carlos@athas
+carlos@redhat.com namespaces=3D"git" AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY=
29tAAAAIDZzdsWqmGyUI6QmjbuvCJGE6wt0MxWWuG2I2CEtv3xfAAAABHNzaDo=3D Nitrokey =
Upstream
 dje.gcc@gmail.com namespaces=3D"git" ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACA=
QD5GbQEkCsI251G3QC790jlTD3/BzHjMTNK/hvsibIUl9/xhXz00LaXsV3Cjcf/xZW6UX9vd4J5=
TmTNoBxc+sODqHTt8RS9qPJbdQbRn1+L5rjTigsdZpvlImVhC3E7moXoLe4evDIxWy8rMIms0DN=
SGGJMp5qt9noaplXro+zuUBXS71xbEmyrVlNdeImZEyadWg1xPoHZrCIiGOQaFMVigbxGrhuUsY=
SC/6Y6nKbXnGCS795K4w3vLQWOsPGkmeALfyrgTwTW6goa0uIJORLznWWPJgqJs5LBOgP0WQ8Fx=
kyglrC0cEiLD7QC2UXrqP6ygyA4yMHLJN463XGrB0A2WM+Q2btUKgs8ItNeqX2Pp4fFv4xXwqQ9=
IIS03zTFaoYKt+9o97mrZTLuzM4jUhPDDjmGeSJMbgseeuBE1Soh64n9DprufYxSSeuNTtRYmrn=
eV+fuuh/X5gAKlkxbejoOvjSCdm123f9bOSBckYqvuwzAeX0BFRnq4KitjYk7pbnk0DumQ2L8FM=
KhPIWUt2Wfait7E3sMMc+PsS1w7Oow2ydnfo8kA1bb2AKCxbApzaX6RcBecho3EmhfDFBkZb89d=
OYRwuVq48ER6xlkvy9A7QI9iGcwA5nGrNSRPpQZTegoxu4qHgval2DDUxT0/8dbqaJb3rP3VpTA=
92V9Q3bWMQ=3D=3D dje.gcc@gmail.com
--=20
2.56.1


